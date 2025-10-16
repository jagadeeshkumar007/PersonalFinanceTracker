package com.pft.dao;

import java.util.Optional;

import com.pft.model.Profile;

public interface ProfileDao {
	// Save a new profile
	Profile save(Profile profile);

	// Find a profile by its ID
	Optional<Profile> findById(int id);

	// Find a profile by user ID
	Optional<Profile> findByUserId(int userId);

	// Update an existing profile
	boolean update(Profile profile);

	// Delete a profile by its ID
	boolean delete(int id);

}