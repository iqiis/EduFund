package com.edufund.exception;

public class AuthenticationException extends EduFundException {
    public AuthenticationException(String message) {
        super("AUTH_FAILED", message);
    }

    public AuthenticationException(String message, Throwable cause) {
        super("AUTH_FAILED", message, cause);
    }
}