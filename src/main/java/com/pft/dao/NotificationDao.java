package com.pft.dao;

import java.util.List;

import com.pft.model.Notification;

public interface NotificationDao {
	// Add a new notification
	void addNotification(Notification notification);

	// Retrieve a notification by its ID
	Notification getNotificationById(int id);

	// Get all notifications for a specific user
	List<Notification> getNotificationsByUserId(int userId);

	// Delete a notification by its ID
	boolean deleteNotification(int id);

	// Create a budget exceeded notification if it doesn't already exist
	void createBudgetExceededNotificationIfNotExists(int userId, String message, int month, int year);

	// Mark a notification as read by its ID
	boolean markNotificationAsRead(int id);

}
