package com.ricemath.blackhole;

/** An error of the library: the kind, the name of the argument that is wrong, and the reason. */
public final class BlackholeException extends RuntimeException {
    private static final long serialVersionUID = 1L;
    /** The kind. */
    private final String kind;
    /** The name of the wrong argument. */
    private final String argument;
    /** The reason. */
    private final String reason;
    /** The status code. */
    private final int status;
    /** The line of the config text. */
    private final int line;

    /**
     * Makes an error.
     *
     * @param kind the kind, for example OutOfRange or UnknownKey
     * @param argument the name of the argument or key that is wrong, or an empty text
     * @param reason the reason
     * @param status the status code of the C library
     * @param line the line of the config text, or 0
     */
    public BlackholeException(String kind, String argument, String reason, int status, int line) {
        super(kind + (argument.isEmpty() ? "" : " (" + argument + ")") + ": " + reason
            + (line > 0 ? " at line " + line : ""));
        this.kind = kind;
        this.argument = argument;
        this.reason = reason;
        this.status = status;
        this.line = line;
    }

    /**
     * The value of this field.
     *
     * @return the kind, for example OutOfRange
     */
    public String kind() {
        return kind;
    }

    /**
     * The value of this field.
     *
     * @return the name of the argument that is wrong, or an empty text
     */
    public String argument() {
        return argument;
    }

    /**
     * The value of this field.
     *
     * @return the reason
     */
    public String reason() {
        return reason;
    }

    /**
     * The value of this field.
     *
     * @return the status code of the C library
     */
    public int status() {
        return status;
    }

    /**
     * The value of this field.
     *
     * @return the line of the config text (first line 1), or 0
     */
    public int line() {
        return line;
    }
}
