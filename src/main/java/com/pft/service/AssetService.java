package com.pft.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.pft.dao.AssetDao;
import com.pft.model.Asset;

@Service
public class AssetService {
	@Autowired
	AssetDao assetDao;

	public void addAsset(Asset asset) {
		assetDao.save(asset);
	}

	public List<Asset> findByUserId(int userId) {
		return assetDao.findByUserId(userId);
	}

	public Asset findByAssetId(int id) {
		return assetDao.findById(id);
	}

	public boolean editAsset(Asset asset) {
		return assetDao.update(asset);
	}

	public boolean deleteAsset(int id) {
		return assetDao.deleteById(id);
	}

	public double TotalAssetValue(int userId) {
		return assetDao.calculateTotalAssetValue(userId);
	}

}
