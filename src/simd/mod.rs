//! SIMD kernels of the batch calls. The scalar kernels are the reference: each result has the bits of
//! the plain function. Only the `simd` feature compiles this module.

#[cfg(target_arch = "x86_64")]
pub(crate) mod x86_64;

#[cfg(target_arch = "aarch64")]
pub(crate) mod aarch64;

use core::sync::atomic::{AtomicBool, Ordering};

/// When set, the batch calls use the scalar kernel only.
static FORCE_SCALAR: AtomicBool = AtomicBool::new(false);

/// Force (or release) the scalar kernel. A hook for tests.
pub(crate) fn force_scalar(on: bool) {
    FORCE_SCALAR.store(on, Ordering::Relaxed);
}

/// True when the AVX2 kernels run: the processor has AVX2 and the scalar kernel is not forced.
pub(crate) fn avx2_available() -> bool {
    if FORCE_SCALAR.load(Ordering::Relaxed) {
        return false;
    }
    #[cfg(all(target_arch = "x86_64", feature = "std"))]
    {
        std::is_x86_feature_detected!("avx2")
    }
    #[cfg(all(target_arch = "x86_64", not(feature = "std")))]
    {
        cfg!(target_feature = "avx2")
    }
    #[cfg(not(target_arch = "x86_64"))]
    {
        false
    }
}

/// True when the NEON kernels run: NEON is always present on ARM64, so only the forced scalar kernel
/// turns them off.
pub(crate) fn neon_available() -> bool {
    cfg!(target_arch = "aarch64") && !FORCE_SCALAR.load(Ordering::Relaxed)
}
