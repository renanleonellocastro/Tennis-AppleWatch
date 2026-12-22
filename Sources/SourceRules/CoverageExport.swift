/// The part of the llvm-cov export format the coverage gate reads.
struct CoverageExport: Decodable {
    struct Unit: Decodable {
        let files: [File]
    }

    struct File: Decodable {
        let filename: String
        let summary: Summary

        var coverage: CoverageFile {
            CoverageFile(path: filename, linePercent: summary.lines.percent, regionPercent: summary.regions.percent)
        }
    }

    struct Summary: Decodable {
        let lines: Count
        let regions: Count
    }

    struct Count: Decodable {
        let percent: Double
    }

    let data: [Unit]
}
