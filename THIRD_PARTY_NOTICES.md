# Third-Party Notices — DATACOMSAT VerifyNet v0.2.4

© 2026 M.M — DATACOMSAT. VerifyNet itself is distributed under the DATACOMSAT Freeware License (see `LICENSE`).

VerifyNet is written in Go and compiled as a statically linked binary. The binaries therefore include parts of the Go runtime and standard library. VerifyNet declares no external Go module (`go.mod` lists no dependency), which was confirmed by inspecting the build information of the v0.2.4 binaries (Go 1.27.3).

| Component | Version | Licence | Used as |
|---|---|---|---|
| Go runtime and standard library (The Go Authors) | Go 1.27.3 | BSD 3-Clause | Included in the compiled binaries |
| Go vendored packages `golang.org/x/crypto`, `golang.org/x/net`, `golang.org/x/sys`, `golang.org/x/text` (The Go Authors) | As shipped with Go 1.27.3 | BSD 3-Clause | Included in the compiled binaries where used by the standard library |

## BSD 3-Clause License — Go

```
Copyright 2009 The Go Authors.

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are
met:

   * Redistributions of source code must retain the above copyright
notice, this list of conditions and the following disclaimer.
   * Redistributions in binary form must reproduce the above
copyright notice, this list of conditions and the following disclaimer
in the documentation and/or other materials provided with the
distribution.
   * Neither the name of Google LLC nor the names of its
contributors may be used to endorse or promote products derived from
this software without specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS
"AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR
A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT
OWNER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL,
SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT
LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE,
DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY
THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
(INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
```

The vendored `golang.org/x/*` packages are distributed under the same BSD 3-Clause licence, Copyright 2009 The Go Authors.
