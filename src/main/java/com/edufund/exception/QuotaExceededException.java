package com.edufund.exception;

public class QuotaExceededException extends EduFundException {
    public QuotaExceededException(String message) {
        super("QUOTA_EXCEEDED", message);
    }
}