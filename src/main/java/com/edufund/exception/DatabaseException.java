package com.edufund.exception;

public class DatabaseException extends EduFundException {
    public DatabaseException(String message, Throwable cause) {
        super("DB_ERROR", message, cause);
    }
}