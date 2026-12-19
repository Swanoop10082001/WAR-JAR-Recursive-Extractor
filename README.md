# WAR-JAR Recursive Extractor

A lightweight Windows Batch automation tool that recursively extracts `.war` and `.jar` archives into a common output directory.

## Overview

WAR-JAR Recursive Extractor is designed to simplify the extraction of Java web application archives and Java archive files.

It automatically searches a specified source directory for WAR and JAR files, extracts them, and scans the output directory for nested archives until no unprocessed archives remain.

## Features

- Recursive detection of `.war` and `.jar` files.
- Automatic extraction using Windows TAR.
- Nested archive extraction.
- Common output directory for extracted contents.
- Option to retain or delete original archives.
- Custom source and destination directory support.
- Process tracking to avoid extracting the same archive repeatedly.

## Requirements

- Windows 10 (version 1803 or later) or Windows 11.
- Windows Command Prompt.
- `tar` command available in the system PATH.
- Read and write permissions for the selected directories.

## Project Structure

```text
WAR-JAR-Recursive-Extractor/
│
├── war.bat
├── README.md
├── LICENSE
└── .gitignore
```

## Installation

1. Clone this repository:

```bash
git clone https://github.com/YOUR-USERNAME/WAR-JAR-Recursive-Extractor.git
```

2. Navigate into the project:

```bash
cd WAR-JAR-Recursive-Extractor
```

3. Run the batch file.

## Usage

### Basic execution

```cmd
war.bat
```

By default:
- Source directory: Current working directory.
- Output directory: `_merged` inside the current working directory.

### Specify a source directory

```cmd
war.bat "C:\Projects\Archives"
```

### Specify source and output directories

```cmd
war.bat "C:\Projects\Archives" "C:\Projects\Extracted"
```

## How It Works

**Phase 1: Initial Extraction**

The script searches the source directory recursively for `.war` and `.jar` files and extracts them into the output directory.

**Phase 2: Nested Archive Extraction**

It scans the output directory for additional WAR and JAR files and extracts newly discovered archives.

**Phase 3: Completion**

The process repeats until no new archives are discovered.

Finally, the script displays the total number of archives processed and the output directory.

## Configuration

Inside the batch file:

```bat
set "KEEP_ARCHIVES=1"
```

- `1` = Keep original WAR and JAR files.
- `0` = Delete original archives after extraction.

**Note:** Deletion is permanent. Use the default setting unless you have backups.

## Example

```text
Source:
Archives/
├── application.war
├── library.jar
└── nested/
    └── module.war

Output:
_merged/
├── WEB-INF/
├── META-INF/
└── extracted application contents
```

Actual output depends on the contents and internal directory structures of the archives.

## Limitations

- Windows only.
- Requires the Windows TAR utility.
- Archives are extracted into a shared destination.
- Files with conflicting paths may overwrite each other.
- Extraction errors are not currently handled comprehensively.

## Security Notice

Only extract archives from trusted sources. Inspect archive contents before extraction, and use a dedicated output directory. Do not run this script on untrusted archives without appropriate precautions.

## Future Improvements

- Better extraction error handling.
- Collision detection and overwrite protection.
- Extraction logging.
- Archive validation.
- Configurable archive retention.
- Improved handling of deeply nested archives.

## License

This project is licensed under the MIT License.

See the [LICENSE](LICENSE) file for details.
## Author

Developed as a Windows Batch automation utility for recursive WAR and JAR archive extraction.

Contributions, suggestions, and improvements are welcome!
