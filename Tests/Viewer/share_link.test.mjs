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
    const report = buildReport(decoded.snapshot);
    assert.equal(report.kind, fixture.kind);
    assert.equal(report.activity.start, '2025-12-22T14:00:00+00:00');
    (fixture.kind === 'match' ? checkMatch : checkPractice)(fixture, report);
  });
}
