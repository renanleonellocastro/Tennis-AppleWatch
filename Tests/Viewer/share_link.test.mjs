// Decodes the share links the Swift code writes with the JavaScript of the web report itself, and checks that
// the report replays every match to the same score and statistics as the Swift engine.
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { resolve } from 'node:path';
import { test } from 'node:test';
import { pathToFileURL } from 'node:url';

const viewerDirectory = resolve(process.env.VIEWER_DIR ?? '.build/viewer/viewer');
const fixtures = JSON.parse(readFileSync(process.env.SHARE_FIXTURES ?? '.build/share-fixtures.json', 'utf8'));

async function viewerModule(path) {
  return import(pathToFileURL(resolve(viewerDirectory, path)).href);
}

const { decodeShare } = await viewerModule('js/report/share.js');
const { buildReport } = await viewerModule('js/report/model.js');
const { STAT_NAMES } = await viewerModule('js/export/statistics.js');
const { fitToCourt } = await viewerModule('js/export/court_fit.js');

const SEMICIRCLES_PER_DEGREE = 2 ** 31 / 180;

/** The track the viewer would draw from the same route read out of a Garmin file. */
function expectedTrack(route) {
  const semicircles = route.map(([, latitude, longitude]) => [latitude * SEMICIRCLES_PER_DEGREE, longitude * SEMICIRCLES_PER_DEGREE]);
  return fitToCourt(semicircles).points.map(([across, along], index) => [route[index][0], across * 10, along * 10]);
}

/** Same seconds, and each position within a decimeter: the two fits round their sums differently. */
function checkTrack(fixture, decoded) {
  if (fixture.route === undefined) {
    assert.equal(decoded.snapshot.track, null);
    return;
  }
  const expected = expectedTrack(fixture.route);
  assert.equal(decoded.snapshot.track.length, expected.length);
  decoded.snapshot.track.forEach(([time, across, along], index) => {
    assert.equal(time, expected[index][0]);
    assert.ok(Math.abs(across - expected[index][1]) <= 1 && Math.abs(along - expected[index][2]) <= 1);
  });
}

function countsOf(statistics) {
  return STAT_NAMES.flatMap((name) => [statistics.me[name], statistics.opponent[name]]);
}

function checkMatch(fixture, report) {
  assert.equal(report.score.text, fixture.score);
  assert.equal(report.score.finished, true);
  assert.equal(report.score.winner, fixture.winner);
  assert.deepEqual(countsOf(report.statistics), fixture.statistics);
  assert.equal(report.points.length, fixture.entries);
  assert.deepEqual(report.log, { expected: fixture.entries, recovered: fixture.entries, missing: 0 });
  assert.equal(report.track.length, fixture.route.length);
}

function checkPractice(fixture, report) {
  const blocks = report.blocks.map((block) => [block.hits, block.misses, block.durationSeconds]);
  assert.deepEqual(blocks, fixture.blocks);
}

for (const fixture of fixtures) {
  test(`the web report reads the Swift link of ${fixture.name}`, async () => {
    const decoded = await decodeShare(fixture.fragment);
    assert.deepEqual(decoded.names, fixture.names);
    assert.equal(decoded.language, fixture.language);
    assert.deepEqual(decoded.snapshot.hr, fixture.heartSeries);
    checkTrack(fixture, decoded);
    const report = buildReport(decoded.snapshot);
    assert.equal(report.kind, fixture.kind);
    assert.equal(report.activity.start, '2025-12-22T14:00:00+00:00');
    (fixture.kind === 'match' ? checkMatch : checkPractice)(fixture, report);
  });
}
