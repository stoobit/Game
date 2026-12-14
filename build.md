# build.md

Execute this code in the `/skia` directory.
 
1. **Step 1:**
`bin/gn gen out/iossim-apple --args='target_os="ios" target_cpu="arm64" ios_use_simulator=true skia_use_metal=true skia_use_partition_alloc=false'`

2. **Step 2:**
`ninja -C out/iossim-apple skia`
