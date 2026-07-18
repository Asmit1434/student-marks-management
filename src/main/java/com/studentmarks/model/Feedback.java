package com.studentmarks.model;

import java.util.Date;

public class Feedback {
    private int feedbackId;
    private int fromUserId;
    private int toUserId;
    private String feedbackType;
    private String subject;
    private String message;
    private int rating;
    private String category;
    private Date feedbackDate;
    private Date createdAt;
    private String fromUserName;
    private String toUserName;

    public Feedback() {
    }

    public Feedback(int feedbackId, int fromUserId, int toUserId, String feedbackType,
                    String subject, String message, int rating, String category,
                    Date feedbackDate, Date createdAt, String fromUserName, String toUserName) {
        this.feedbackId = feedbackId;
        this.fromUserId = fromUserId;
        this.toUserId = toUserId;
        this.feedbackType = feedbackType;
        this.subject = subject;
        this.message = message;
        this.rating = rating;
        this.category = category;
        this.feedbackDate = feedbackDate;
        this.createdAt = createdAt;
        this.fromUserName = fromUserName;
        this.toUserName = toUserName;
    }

    public int getFeedbackId() {
        return feedbackId;
    }

    public void setFeedbackId(int feedbackId) {
        this.feedbackId = feedbackId;
    }

    public int getFromUserId() {
        return fromUserId;
    }

    public void setFromUserId(int fromUserId) {
        this.fromUserId = fromUserId;
    }

    public int getToUserId() {
        return toUserId;
    }

    public void setToUserId(int toUserId) {
        this.toUserId = toUserId;
    }

    public String getFeedbackType() {
        return feedbackType;
    }

    public void setFeedbackType(String feedbackType) {
        this.feedbackType = feedbackType;
    }

    public String getSubject() {
        return subject;
    }

    public void setSubject(String subject) {
        this.subject = subject;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public int getRating() {
        return rating;
    }

    public void setRating(int rating) {
        this.rating = rating;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public Date getFeedbackDate() {
        return feedbackDate;
    }

    public void setFeedbackDate(Date feedbackDate) {
        this.feedbackDate = feedbackDate;
    }

    public Date getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Date createdAt) {
        this.createdAt = createdAt;
    }

    public String getFromUserName() {
        return fromUserName;
    }

    public void setFromUserName(String fromUserName) {
        this.fromUserName = fromUserName;
    }

    public String getToUserName() {
        return toUserName;
    }

    public void setToUserName(String toUserName) {
        this.toUserName = toUserName;
    }
}
