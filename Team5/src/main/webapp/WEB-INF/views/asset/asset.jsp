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
     <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <!-- Chart.js for graphs -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/3.7.0/chart.min.js"></script>
    <!-- Bootstrap JS and Popper.js -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/2.11.6/umd/popper.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.min.js"></script>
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
        
        body {
            background-color: #f8f9fa;
            font-family: Arial, Helvetica, sans-serif;
            padding-left: 250px; /* Make room for the sidebar */
        }
        
        .page-header {
            background-color: var(--dark-color);
            color: white;
            padding: 20px 0;
            margin-bottom: 30px;
            border-radius: 0 0 var(--border-radius) var(--border-radius);
        }
        
        /* Asset Card Styles */
        .asset-card {
            background-color: white;
            border-radius: var(--border-radius);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
            height: 100%;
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
            border-radius: var(--border-radius) var(--border-radius) 0 0;
        }
        
        .asset-card-body {
            padding: 15px;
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
        
        /* Modal Styles */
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
        
    form {
            background-color: #ffffff;
            max-width: 600px;
            margin: 0 auto;
            padding: 35px;
            border-radius: 10px;
            box-shadow: 0 6px 18px rgba(0, 0, 0, 0.1);
        }

        .form-group {
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #333333;
        }

        input[type="text"],
        input[type="number"],
        input[type="date"],
        textarea {
            width: 100%;
            padding: 12px 14px;
            font-size: 15px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
            transition: border-color 0.3s;
        }

        input:focus,
        textarea:focus {
            border-color: #3498db;
            outline: none;
        }

        textarea {
            resize: vertical;
            min-height: 80px;
        }

        .error-message {
            color: #e74c3c;
            font-size: 13px;
            margin-top: 5px;
        }

        input[type="submit"],
        .btn {
            background-color: #3498db;
            color: #ffffff;
            border: none;
            padding: 14px;
            font-size: 16px;
            border-radius: 6px;
            width: 100%;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        input[type="submit"]:hover,
        .btn:hover {
            background-color: #2980b9;
        }

    
    .text-right {
        text-align: right;
    }

    .btn {
        padding: 10px 20px;
        font-size: 14px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        transition: background-color 0.3s;
    }

    .btn-success {
        background-color: #4caf50;
        color: white;
    }

    .btn-success:hover {
        background-color: #43a047;
    }

        /* Responsive Adjustments */
        @media (max-width: 992px) {
            body {
                padding-left: 0;
            }
            
            .sidebar {
                transform: translateX(-100%);
                transition: transform 0.3s ease;
                z-index: 1050;
            }
            
            .sidebar.show {
                transform: translateX(0);
            }
            
            .toggle-sidebar {
                display: block !important;
            }
        }
        
        /* Sidebar toggle button */
        .toggle-sidebar {
            position: fixed;
            top: 10px;
            left: 10px;
            z-index: 1060;
            display: none;
            padding: 5px 10px;
            background-color: var(--primary-color);
            color: white;
            border: none;
            border-radius: var(--border-radius);
        }
        .asset-card-header {
    background-color: var(--primary-color); /* uses #3498db */
    color: white;
    padding: 15px;
    font-size: 18px;
    font-weight: bold;
    border-radius: var(--border-radius) var(--border-radius) 0 0;
}
        
    </style>
</head>
 
<body>
    <%
    // Set the active page for the sidebar
    request.setAttribute("activePage", "assets");
    %>
    <%@ include file="../sidebar.jsp" %>
    
    <!-- Sidebar Toggle Button for Mobile -->
    <button class="toggle-sidebar" id="sidebarToggle">
        <i class="fas fa-bars"></i>
    </button>

    <div class="page-header">
        <div class="container">
            <h1>Assets Management</h1>
        </div>
    </div>
 
    <div class="container">
        <!-- Filter Section -->
        <div class="card mb-4">
            <div class="card-body">
                <div class="row align-items-center">
                    <div class="col-md-4">
                        <label for="sortBy" class="form-label fw-bold me-2">Sort by:</label>
                        <select id="sortBy" class="form-select" onchange="sortAssets()">
                            <option value="name">Name</option>
                            <option value="value">Value</option>
                            <option value="date">Purchase Date</option>
                        </select>
                    </div>
                </div>
            </div>
        </div>
 
        <!-- Assets Grid -->
        <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4 mb-5" id="assetsGrid">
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
            <div class="col">
                <div class="asset-card" onclick="openEditModal('<%= id %>')">
                    <div class="asset-card-header"><%= name %></div>
                    <div class="asset-card-body">
                        <div class="asset-value">₹<%= formattedValue %></div>
                        <div class="asset-date">Purchased: <%= date %></div>
                        <div class="asset-description"><%= desc %></div>
                    </div>
                </div>
            </div>
            <% } %>
        </div>
 
        <!-- Add New Asset Form -->
        <div class="card mb-5">
            <div class="asset-card-header">
    <h2>Add New Asset</h2>
</div>

            <div class="card-body">
                <form action="asset/addAsset" method="post" onsubmit="return validateAddAssetForm()">
    <div class="form-group">
        <label class="form-label" for="assetName">Asset Name</label>
        <input type="text" id="assetName" name="name" class="form-input" required>
        <div class="error-message" id="errorName"></div> <!-- Error message container -->
    </div>

    <div class="form-group">
        <label class="form-label" for="assetValue">Value</label>
        <input type="number" id="assetValue" name="value" class="form-input" step="0.01" min="0" required>
        <div class="error-message" id="errorValue"></div> <!-- Error message container -->
    </div>

    <div class="form-group">
        <label class="form-label" for="purchaseDate">Purchase Date</label>
        <input type="date" id="purchaseDate" name="purchaseDate" class="form-input" required>
        <div class="error-message" id="errorDate"></div> <!-- Error message container -->
    </div>

    <div class="form-group">
        <label class="form-label" for="assetDesc">Description</label>
        <textarea id="assetDesc" name="description" class="form-textarea"></textarea>
        <div class="error-message" id="errorDesc"></div> <!-- Error message container -->
    </div>

    <div class="text-right">
        <button type="submit" class="btn btn-success">Add Asset</button>
    </div>
</form>
            </div>
        </div>
    </div>
 
    <!-- Edit Asset Modal -->
    <div class="modal fade" id="editAssetModal" tabindex="-1" aria-labelledby="editAssetModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="editAssetModalLabel">Edit Asset</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                   <form method="post" id="editAssetForm" onsubmit="return validateEditAssetForm()">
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
                
               <!--  <div class="text-right">
                    <button type="button" class="btn btn-danger" onclick="deleteAsset()">Delete</button>
                    <button type="submit" class="btn btn-success">Update Asset</button>
                </di>  -->
            </form>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-danger" onclick="deleteAsset()">
                        <i class="fas fa-trash-alt me-2"></i>Delete
                    </button>
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn btn-primary" onclick="updateAsset()">
                        <i class="fas fa-save me-2"></i>Update
                    </button>
                </div>
            </div>
        </div>
    </div>
 
<script>
        // Initialize Bootstrap modal
        let editModal;
        
        document.addEventListener('DOMContentLoaded', function() {
            editModal = new bootstrap.Modal(document.getElementById('editAssetModal'));
            
            // Sidebar toggle functionality for mobile
            const sidebarToggle = document.getElementById('sidebarToggle');
            const sidebar = document.querySelector('.sidebar');
            
            if (sidebarToggle) {
                sidebarToggle.addEventListener('click', function() {
                    sidebar.classList.toggle('show');
                });
            }
            
            // Close sidebar when clicking outside on mobile
            document.addEventListener('click', function(event) {
                const isClickInsideSidebar = sidebar.contains(event.target);
                const isClickOnToggle = sidebarToggle.contains(event.target);
                
                if (!isClickInsideSidebar && !isClickOnToggle && sidebar.classList.contains('show')) {
                    sidebar.classList.remove('show');
                }
            });
        });
        
        function updateAsset() {
            const assetId = document.getElementById('editAssetId').value;
         
            const updatedAsset = {
                "id": parseInt(assetId),
                "name": document.getElementById('editAssetName').value,
                "value": parseFloat(document.getElementById('editAssetValue').value),
                "purchaseDate": formatTimestampToDateString(new Date(document.getElementById('editPurchaseDate').value).getTime()),
                "description": document.getElementById('editAssetDesc').value
            };
            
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
                editModal.hide();
                location.reload(); // reload or re-render the UI
            })
            .catch(error => {
                alert('Error: ' + error.message);
            });
        }
        
        function openEditModal(assetId) {
            document.getElementById('editAssetId').value = assetId;
         
            fetch(`asset/getById/\${assetId}`)
                .then(response => {
                    if (!response.ok) {
                        throw new Error('Failed to fetch asset data.');
                    }
                    return response.json();
                })
                .then(asset => {
                	console.log(asset);
                    document.getElementById('editAssetName').value = asset.name;
                    document.getElementById('editAssetValue').value = asset.value;
                    document.getElementById('editPurchaseDate').value = formatTimestampToDateString(asset.purchaseDate);
                    document.getElementById('editAssetDesc').value = asset.description || '';
                    editModal.show();
                })
                .catch(error => {
                    alert(error.message);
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
                editModal.hide();
                location.reload(); // reload to update UI
            })
            .catch(error => {
                alert('Error: ' + error.message);
            });
        }
        
        function sortAssets() {
            const sortBy = document.getElementById('sortBy').value;
            const grid = document.getElementById('assetsGrid');
            const cards = Array.from(grid.getElementsByClassName('col'));
         
            cards.sort((a, b) => {
                const aCard = a.querySelector('.asset-card');
                const bCard = b.querySelector('.asset-card');
                
                const aName = aCard.querySelector('.asset-card-header').innerText;
                const bName = bCard.querySelector('.asset-card-header').innerText;
         
                const aValue = parseFloat(aCard.querySelector('.asset-value').innerText.replace('$', '').replace(/,/g, ''));
                const bValue = parseFloat(bCard.querySelector('.asset-value').innerText.replace('$', '').replace(/,/g, ''));
         
                const aDate = new Date(aCard.querySelector('.asset-date').innerText.replace('Purchased: ', ''));
                const bDate = new Date(bCard.querySelector('.asset-date').innerText.replace('Purchased: ', ''));
                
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

        function validateAddAssetForm() {
            // Clear any previous error messages
            clearErrors();

            const value = parseFloat(document.getElementById('assetValue').value);
            const purchaseDateStr = document.getElementById('purchaseDate').value;

            let isValid = true;

            // Check if asset value is greater than 0
            if (value <= 0) {
                showError('errorValue', 'Asset value must be greater than 0.');
                isValid = false;
            }

            // Check if purchase date is today or in the past
            const purchaseDate = new Date(purchaseDateStr);
            const today = new Date();
             // Normalize time

            if (purchaseDate > today) {
                showError('errorDate', 'Purchase date must be today or in the past.');
                isValid = false;
            }

            return isValid;
        }

        // Helper functions to manage error messages
        function showError(fieldId, message) {
            const errorElement = document.getElementById(fieldId);
            errorElement.innerText = message;
            errorElement.style.color = 'red'; // Styling the error message
        }

        function clearErrors() {
            // Clear all error messages
            const errorElements = document.querySelectorAll('.error-message');
            errorElements.forEach(element => {
                element.innerText = '';
            });
        }
        function validateEditAssetForm() {
            // Clear previous error messages
            clearEditErrors();

            const value = parseFloat(document.getElementById('editAssetValue').value);
            const purchaseDateStr = document.getElementById('editPurchaseDate').value;

            let isValid = true;

            // Check if asset value is greater than 0
            if (value <= 0) {
                showEditError('editErrorValue', 'Asset value must be greater than 0.');
                isValid = false;
            }

            // Check if purchase date is today or in the past
            const purchaseDate = new Date(purchaseDateStr);
            const today = new Date();
            today.setHours(0, 0, 0, 0); // Normalize time

            if (purchaseDate > today) {
                showEditError('editErrorDate', 'Purchase date must be today or in the past.');
                isValid = false;
            }

            return isValid;
        }

        // Helper functions for editing asset validation

        function showEditError(fieldId, message) {
            const errorElement = document.getElementById(fieldId);
            errorElement.innerText = message;
            errorElement.style.color = 'red'; // Styling the error message
        }

        function clearEditErrors() {
            // Clear all error messages for the Edit Asset form
            const errorElements = document.querySelectorAll('.error-message');
            errorElements.forEach(element => {
                element.innerText = '';
            });
        }
        
    </script>
</body>
</html>