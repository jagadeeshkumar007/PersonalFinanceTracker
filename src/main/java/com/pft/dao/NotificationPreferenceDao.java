package com.pft.dao;

import java.util.List;

import com.pft.model.NotificationPreference;

public interface NotificationPreferenceDao {
	// Add a new notification preference
	NotificationPreference addPreference(NotificationPreference preference);

	// Retrieve a notification preference by its ID
	NotificationPreference getPreferenceById(int id);

	// Get all notification preferences for a specific user
	List<NotificationPreference> getPreferencesByUserId(int userId);

	// Update an existing notification preference
	void updatePreference(NotificationPreference preference);

	// Delete a notification preference by its ID
	void deletePreference(int id);

}
