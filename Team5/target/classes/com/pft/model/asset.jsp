<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.pft.model.Asset" %> 
<%@ page import="java.sql.Date" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.text.DecimalFormat" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Assets Management | Personal Finance Tracker</title>
    <style>
    :root {
            --primary-color: #3498db;
            --secondary-color: #2ecc71;
            --dark-color: #2c3e50;
            --light-color: #ecf0f1;
            --danger-color: #e74c3c;
            --warning-color: #f39c12;
            --border-radius: 8px;
        }
        
        /* General Styles */
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }
        
        body {
            background-color: #f8f9fa;
            font-family: Arial, Helvetica, sans-serif;
            line-height: 1.6;
            color: #333;
        }
        
        .container {
            width: 85%;
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        
        /* Header Styles */
        .page-header {
            background-color: var(--dark-color);
            color: white;
            padding: 20px 0;
            margin-bottom: 30px;
            border-radius: 0 0 var(--border-radius) var(--border-radius);
        }
        
        .page-header h1 {
            margin: 0;
            padding: 0 20px;
            font-size: 24px;
        }
        
        /* Cards Grid */
        .assets-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
            margin-bottom: 40px;
        }
        
        /* Asset Card Styles */
        .asset-card {
            background-color: white;
            border-radius: var(--border-radius);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
            overflow: hidden;
            cursor: pointer;
        }
        
        .asset-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
        }
        
        .asset-card-header {
            background-color: var(--primary-color);
            color: white;
            padding: 15px;
            font-size: 18px;
            font-weight: bold;
        }
        
        .asset-card-body {
            padding: 15px;
        }
        
        .asset-detail {
            margin-bottom: 10px;
            display: flex;
            justify-content: space-between;
        }
        
        .asset-value {
            font-size: 24px;
            font-weight: bold;
            color: var(--dark-color);
            margin: 10px 0;
        }
        
        .asset-date {
            color: #777;
            font-size: 14px;
        }
        
        .asset-description {
            margin-top: 10px;
            font-size: 14px;
            color: #555;
        }
        
        /* Form Styles */
        .form-container {
            background-color: white;
            border-radius: var(--border-radius);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            padding: 20px;
            margin-bottom: 30px;
        }
        
        .form-title {
            font-size: 20px;
            margin-bottom: 20px;
            color: var(--dark-color);
            padding-bottom: 10px;
            border-bottom: 1px solid #eee;
        }
        
        .form-group {
            margin-bottom: 15px;
        }
        
        .form-label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: #555;
        }
        
        .form-input {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: var(--border-radius);
            font-size: 16px;
            transition: border-color 0.3s;
        }
        
        .form-input:focus {
            outline: none;
            border-color: var(--primary-color);
        }
        
        .form-textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: var(--border-radius);
            font-size: 16px;
            min-height: 100px;
            resize: vertical;
        }
        
        .form-textarea:focus {
            outline: none;
            border-color: var(--primary-color);
        }
        
        /* Button Styles */
        .btn {
            display: inline-block;
            padding: 10px 20px;
            background-color: var(--primary-color);
            color: white;
            border: none;
            border-radius: var(--border-radius);
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s;
        }
        
        .btn:hover {
            background-color: #2980b9;
        }
        
        .btn-success {
            background-color: var(--secondary-color);
        }
        
        .btn-success:hover {
            background-color: #27ae60;
        }
        
        .btn-danger {
            background-color: var(--danger-color);
        }
        
        .btn-danger:hover {
            background-color: #c0392b;
        }
        
        /* Filter Section */
        .filter-section {
            background-color: white;
            border-radius: var(--border-radius);
            padding: 15px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }
        
        .filter-label {
            font-weight: bold;
            margin-right: 10px;
        }
        
        .filter-select {
            padding: 8px;
            border-radius: var(--border-radius);
            border: 1px solid #ddd;
        }
        
        /* Modal Styles for Edit */
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.5);
            z-index: 1000;
            overflow: auto;
        }
        
        .modal-content {
            background-color: white;
            margin: 10% auto;
            padding: 20px;
            width: 80%;
            max-width: 600px;
            border-radius: var(--border-radius);
            position: relative;
        }
        
        .close-btn {
            position: absolute;
            top: 10px;
            right: 10px;
            font-size: 24px;
            cursor: pointer;
            color: #aaa;
        }
        
        .close-btn:hover {
            color: #555;
        }
        
        /* Utilities */
        .text-right {
            text-align: right;
        }
        
        .mt-10 {
            margin-top: 10px;
        }
        
        .mt-20 {
            margin-top: 20px;
        }
        
        .mb-10 {
            margin-bottom: 10px;
        }
        
        /* Responsive Adjustments */
        @media (max-width: 768px) {
            .assets-grid {
                grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            }
            
            .container {
                width: 90%;
            }
        }
        
        @media (max-width: 480px) {
            .assets-grid {
                grid-template-columns: 1fr;
            }
            
            .filter-section {
                flex-direction: column;
                align-items: flex-start;
            }
        }
    </style>
</head>
<body>
    <div class="page-header">
        <div class="container">
            <h1>Assets Management</h1>
        </div>
    </div>

    <div class="container">
        <!-- Filter Section -->
        <div class="filter-section">
            <div>
                <span class="filter-label">Sort by:</span>
                <select id="sortBy" class="filter-select" onchange="sortAssets()">
                    <option value="name">Name</option>
                    <option value="value">Value</option>
                    <option value="date">Purchase Date</option>
                </select>
            </div>
        </div>

        <!-- Assets Grid -->
        <div class="assets-grid" id="assetsGrid">
            <!-- Asset cards will be populated here -->
            <% 
            // Sample data for demonstration - in real app, this would come from the controller
            List<Asset> l = (List<Asset>) request.getAttribute("assets");
            
            for(Asset asset : l) {
                int id = asset.getId();
                int userid = asset.getUserId();
                String name = asset.getName();
                Double value = asset.getValue();
                DecimalFormat df = new DecimalFormat("#,###");
                String formattedValue = df.format(value);
                Date sqlDate = asset.getPurchaseDate();
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                String date = sdf.format(sqlDate);
                String desc = asset.getDescription();
            %>
            <div class="asset-card" onclick="openEditModal('<%= id %>')">
                <div class="asset-card-header"><%= name %></div>
                <div class="asset-card-body">
                    <div class="asset-value">₹ <%= formattedValue %></div>
                    <div class="asset-date">Purchased: <%= date %></div>
                    <div class="asset-description"><%= desc %></div>
                </div>
            </div>
            <% } %>
        </div>

        <!-- Add New Asset Form -->
        <div class="form-container">
            <h2 class="form-title">Add New Asset</h2>
            <form action="asset/addAsset" method="post">
                <div class="form-group">
                    <label class="form-label" for="assetName">Asset Name</label>
                    <input type="text" id="assetName" name="name" class="form-input" required>
                </div>
                
                <div class="form-group">
                    <label class="form-label" for="assetValue">Value</label>
                    <input type="number" id="assetValue" name="value" class="form-input" step="0.01" min="0" required>
                </div>
                
                <div class="form-group">
                    <label class="form-label" for="purchaseDate">Purchase Date</label>
                    <input type="date" id="purchaseDate" name="purchaseDate" class="form-input" required>
                </div>
                
                <div class="form-group">
                    <label class="form-label" for="assetDesc">Description</label>
                    <textarea id="assetDesc" name="description" class="form-textarea"></textarea>
                </div>
                
                <div class="text-right">
                    <button type="submit" class="btn btn-success">Add Asset</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Edit Asset Modal -->
    <div id="editAssetModal" class="modal">
        <div class="modal-content">
            <span class="close-btn" onclick="closeEditModal()">&times;</span>
            <h2 class="form-title">Edit Asset</h2>
            <form method="post" id="editAssetForm">
                <input type="hidden" id="editAssetId" name="astId">
                
                <div class="form-group">
                    <label class="form-label" for="editAssetName">Asset Name</label>
                    <input type="text" id="editAssetName" name="astName" class="form-input" required>
                </div>
                
                <div class="form-group">
                    <label class="form-label" for="editAssetValue">Current Value</label>
                    <input type="number" id="editAssetValue" name="astValue" class="form-input" step="0.01" min="0" required>
                </div>
                
                <div class="form-group">
                    <label class="form-label" for="editPurchaseDate">Purchase Date</label>
                    <input type="date" id="editPurchaseDate" name="astPurchaseDate" class="form-input" required>
                </div>
                
                <div class="form-group">
                    <label class="form-label" for="editAssetDesc">Description</label>
                    <textarea id="editAssetDesc" name="astDesc" class="form-textarea"></textarea>
                </div>
                
                <div class="text-right">
                    <button type="button" class="btn btn-danger" onclick="deleteAsset()">Delete</button>
                    <button type="submit" class="btn btn-success">Update Asset</button>
                </div>
            </form>
        </div>
    </div>

    <script>
    document.getElementById('editAssetForm').addEventListener('submit', function (event) {
        event.preventDefault();
     
        const assetId = document.getElementById('editAssetId').value;
     
        const updatedAsset = {
        		"id": parseInt(assetId),
        		"name": document.getElementById('editAssetName').value,
        		"value": parseFloat(document.getElementById('editAssetValue').value),
            "purchaseDate": formatTimestampToDateString(new Date(document.getElementById('editPurchaseDate').value).getTime()),
            "description": document.getElementById('editAssetDesc').value
        };
     	console.log(updatedAsset);
        fetch("asset/edit", {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(updatedAsset)
        })
        .then(response => {
            if (!response.ok) {
                throw new Error('Failed to update asset');
            }
            return response.json();
        })
        .then(data => {
            alert('Asset updated successfully!');
            closeEditModal();
            location.reload(); // reload or re-render the UI
        })
        .catch(error => {
            alert('Error: ' + error.message);
        });
    });
    
        // JavaScript for modal functionality
        function openEditModal(assetId) {
        	document.getElementById('editAssetModal').style.display = 'block';
            document.getElementById('editAssetId').value = assetId;
         
            fetch(`asset/getById/\${assetId}`)
                .then(response => {
                    if (!response.ok) {
                        throw new Error('Failed to fetch asset data.');
                    }
                    return response.json();
                })
                .then(asset => {
                    document.getElementById('editAssetName').value = asset.name;
                    document.getElementById('editAssetValue').value = asset.value;
                    document.getElementById('editPurchaseDate').value = formatTimestampToDateString(asset.purchaseDate);
                    document.getElementById('editAssetDesc').value = asset.description || '';
                })
                .catch(error => {
                    alert(error.message);
                    closeEditModal();
                });
        }
        function formatTimestampToDateString(timestamp) {
            if (!timestamp) return '';
            const date = new Date(parseInt(timestamp));
            const year = date.getFullYear();
            const month = String(date.getMonth() + 1).padStart(2, '0');
            const day = String(date.getDate()).padStart(2, '0');
            return `\${year}-\${month}-\${day}`;
        } 
        function closeEditModal() {
            document.getElementById('editAssetModal').style.display = 'none';
        }
        
        function deleteAsset() {
            const assetId = document.getElementById('editAssetId').value;
            if (!confirm("Are you sure you want to delete this asset?")) return;
            
            fetch(`asset/deleteById/\${assetId}`, {
                method: 'DELETE'
            })
            .then(response => {
                if (!response.ok) {
                    throw new Error('Failed to delete asset');
                }
                return response.text(); // or .json() if returning a JSON response
            })
            .then(message => {
                alert("Asset deleted successfully!");
                location.reload(); // reload to update UI
            })
            .catch(error => {
                alert('Error: ' + error.message);
            });
        }
        
        function filterAssets() {
            // In a real application, you would filter the assets
            // For this example, we'll just log the filter
            console.log('Filter by: ' + document.getElementById('filterType').value);
        }
        
        function sortAssets() {
        	const sortBy = document.getElementById('sortBy').value;
            const grid = document.getElementById('assetsGrid');
            const cards = Array.from(grid.getElementsByClassName('asset-card'));
         
            cards.sort((a, b) => {
                const aName = a.querySelector('.asset-card-header').innerText;
                const bName = b.querySelector('.asset-card-header').innerText;
         
                const aValue = parseFloat(a.querySelector('.asset-value').innerText.replace('$', ''));
                const bValue = parseFloat(b.querySelector('.asset-value').innerText.replace('$', ''));
         
                const aDate = new Date(a.querySelector('.asset-date').innerText.replace('Purchased: ', ''));
                const bDate = new Date(b.querySelector('.asset-date').innerText.replace('Purchased: ', ''));
                if (sortBy === 'name') {
                    return aName.localeCompare(bName);
                } else if (sortBy === 'value') {
                    return bValue - aValue; // descending
                } else if (sortBy === 'date') {
                    return bDate - aDate; // latest first
                }
                return 0;
            });
         
            // Re-render the sorted cards
            grid.innerHTML = '';
            cards.forEach(card => grid.appendChild(card));
        }
		
        // Close modal when clicking outside of it
        window.onclick = function(event) {
            const modal = document.getElementById('editAssetModal');
            if (event.target === modal) {
                closeEditModal();
            }
        }
    </script>
</body>
</html>
