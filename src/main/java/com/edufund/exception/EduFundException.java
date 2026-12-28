package com.edufund.exception;

public class EduFundException extends Exception {
    private final String errorCode;

    public EduFundException(String errorCode, String message) {
        super(message);
        this.errorCode = errorCode;
    }

    public EduFundException(String errorCode, String message, Throwable cause) {
        super(message, cause);
        this.errorCode = errorCode;
    }

    public String getErrorCode() {
        return errorCode;
    }
}