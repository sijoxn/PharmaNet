<?php
require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/includes/auth.php';

requireLogin();

$medicineQuery = trim($_GET['medicine'] ?? '');
$selectedArea = trim($_GET['area'] ?? '');

$areasStmt = $pdo->query('SELECT DISTINCT area FROM pharmacies ORDER BY area ASC');
$areas = $areasStmt->fetchAll(PDO::FETCH_COLUMN);

$sql = '
    SELECT
        m.medicine_name,
        m.generic_name,
        m.form,
        m.strength,
        p.pharmacy_name,
        p.area,
        p.contact_phone,
        ma.advertised_price,
        ma.status,
        ma.last_updated
    FROM medicine_availability ma
    INNER JOIN medicines m ON ma.medicine_id = m.medicine_id
    INNER JOIN pharmacies p ON ma.pharmacy_id = p.pharmacy_id
    WHERE 1=1
';

$params = [];

if ($medicineQuery !== '') {
    $sql .= ' AND (m.medicine_name LIKE :medicine OR m.generic_name LIKE :generic)';
    $params[':medicine'] = '%' . $medicineQuery . '%';
    $params[':generic'] = '%' . $medicineQuery . '%';
}

if ($selectedArea !== '') {
    $sql .= ' AND p.area = :area';
    $params[':area'] = $selectedArea;
}

$sql .= ' ORDER BY m.medicine_name ASC, p.area ASC, p.pharmacy_name ASC';

$stmt = $pdo->prepare($sql);
$stmt->execute($params);
$results = $stmt->fetchAll();

function statusBadgeClass(string $status): string {
    switch ($status) {
        case 'Available':
            return 'badge-available';
        case 'Unavailable':
            return 'badge-unavailable';
        default:
            return 'badge-unconfirmed';
    }
}

$pageTitle = 'Search Medicine Availability';
require_once __DIR__ . '/includes/header.php';
?>
<section class="search-section">
    <div class="container">
        <div class="page-intro">
            <h1>Search Medicine Availability</h1>
            <p>Find medicines and view advertised pharmacy availability, prices, and contact details across Gaza Strip areas.</p>
        </div>

        <div class="search-card">
            <form id="searchForm" method="GET" action="search.php" class="search-form">
                <div class="form-group">
                    <label for="medicine">Medicine Name</label>
                    <input
                        type="text"
                        id="medicine"
                        name="medicine"
                        value="<?php echo e($medicineQuery); ?>"
                        placeholder="e.g., Paracetamol, Amoxicillin, Insulin"
                    >
                </div>

                <div class="form-group">
                    <label for="area">Area Filter</label>
                    <select id="area" name="area">
                        <option value="">All Areas</option>
                        <?php foreach ($areas as $area): ?>
                            <option value="<?php echo e($area); ?>" <?php echo ($selectedArea === $area) ? 'selected' : ''; ?>>
                                <?php echo e($area); ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>

                <div class="search-actions">
                    <button type="submit" class="btn btn-primary">Search</button>
                    <a href="search.php" class="btn btn-secondary">Reset</a>
                </div>
            </form>
        </div>

        <div class="results-header">
            <h2>
                <?php if ($medicineQuery === '' && $selectedArea === ''): ?>
                    All Sample Records
                <?php else: ?>
                    Search Results
                <?php endif; ?>
            </h2>
            <span class="result-count"><?php echo count($results); ?> record(s) found</span>
        </div>

        <?php if (empty($results)): ?>
            <div class="empty-state">
                <h3>No Matching Results Found</h3>
                <p>No pharmacy records matched your search criteria. Try another medicine name or select "All Areas".</p>
                <a href="search.php" class="btn btn-primary">Show All Sample Records</a>
            </div>
        <?php else: ?>
            <div class="table-wrapper">
                <table class="results-table">
                    <thead>
                        <tr>
                            <th>Medicine</th>
                            <th>Pharmacy</th>
                            <th>Area</th>
                            <th>Advertised Price</th>
                            <th>Status</th>
                            <th>Contact Phone</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php foreach ($results as $row): ?>
                            <tr>
                                <td>
                                    <strong><?php echo e($row['medicine_name']); ?></strong>
                                    <?php if (!empty($row['strength']) || !empty($row['form'])): ?>
                                        <div class="sub-text"><?php echo e(trim(($row['strength'] ?? '') . ' ' . ($row['form'] ?? ''))); ?></div>
                                    <?php endif; ?>
                                </td>
                                <td><?php echo e($row['pharmacy_name']); ?></td>
                                <td><?php echo e($row['area']); ?></td>
                                <td>
                                    <?php if ($row['advertised_price'] !== null): ?>
                                        <?php echo number_format((float)$row['advertised_price'], 2); ?> ILS
                                    <?php else: ?>
                                        <span class="muted">Not listed</span>
                                    <?php endif; ?>
                                </td>
                                <td>
                                    <span class="badge <?php echo statusBadgeClass($row['status']); ?>">
                                        <?php echo e($row['status']); ?>
                                    </span>
                                </td>
                                <td><?php echo e($row['contact_phone']); ?></td>
                            </tr>
                        <?php endforeach; ?>
                    </tbody>
                </table>
            </div>
        <?php endif; ?>
    </div>
</section>
<?php require_once __DIR__ . '/includes/footer.php'; ?>
