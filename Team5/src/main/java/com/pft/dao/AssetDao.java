package com.pft.dao;

import java.util.List;

import com.pft.model.Asset;

public interface AssetDao {

	// Retrieve all assets
	List<Asset> findAll();

	// Save a new asset
	Asset save(Asset asset);

	// Update an existing asset
	boolean update(Asset asset);

	// Find an asset by ID
	Asset findById(int id);

	// Find all assets for a specific user
	List<Asset> findByUserId(int userId);

	// Find assets by user ID with a minimum value
	List<Asset> findByUserIdAndMinValue(int userId, double minValue);

	// Calculate total value of all assets for a user
	double calculateTotalAssetValue(int userId);

	// Delete an asset by ID
	boolean deleteById(int id);
}