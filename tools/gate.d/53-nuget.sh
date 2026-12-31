# Build the native library before testing the package as a .NET consumer.
step "NuGet: bundled native library and package replay"
nice -n 10 cargo build --offline --locked -j 2 --release -p ricemath-blackhole-capi
bash csharp/pack.sh
