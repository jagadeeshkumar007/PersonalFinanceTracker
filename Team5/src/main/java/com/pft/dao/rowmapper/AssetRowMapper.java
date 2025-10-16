package com.pft.dao.rowmapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.pft.model.Asset;

public class AssetRowMapper implements RowMapper<Asset> {

	@Override
	public Asset mapRow(ResultSet rs, int rowNum) throws SQLException {
		Asset asset = new Asset();

		asset.setId(rs.getInt("ast_id"));
		asset.setUserId(rs.getInt("ast_usr_id"));
		asset.setName(rs.getString("ast_name"));
		asset.setValue(rs.getDouble("ast_value"));

		java.sql.Date purchaseDate = rs.getDate("ast_purchase_date");
		if (purchaseDate != null) {
			asset.setPurchaseDate(purchaseDate);
		}

		asset.setDescription(rs.getString("ast_desc"));

		return asset;
	}
}