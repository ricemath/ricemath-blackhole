# Complete npm package

The JavaScript API adds `load(source?) -> Promise<void>` as an alias of `init(source?)`.
With no source, Node reads `blackhole.wasm` beside the wrapper; browsers fetch that URL.
Existing byte, module, Response and promise inputs remain supported.
No Rust mathematics or public Rust signatures change.

The package check builds an archive, checks its exact file list, installs it offline in a
separate temporary folder and compares a call with the generated native Rust result bit for bit.
It also executes the README example from that installation and checks the browser fetch path
and HTTP failure. The existing WebAssembly replay checks all recorded rows and settings cases.
The Rust workflow test checks manual dry runs (including a dispatch on a tag) and the
push-and-tag publishing condition. The focused replay matched all 906 rows and cases;
the two npm tests passed in under two seconds on the development run.

The workflow uses the supplied pinned actions and trusted publishing through the npm environment.
Actual registry publication and account configuration are outside this task.
