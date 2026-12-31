// Each invocation exercises one C export using buffers owned by the enclosing test.
macro_rules! c_call {
    ($call:expr) => {{
        // SAFETY: each invocation passes live buffers of the stated size and alignment,
        // or intentional null, misaligned or out-of-range pointers that the export rejects.
        unsafe { $call }
    }};
}
