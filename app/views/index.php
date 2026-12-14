<!doctype html>
<html lang="fr">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title> base</title>
</head>
<body>
    <main>
        <h1>Utilisateur de la base</h1>
        <?php if ($user !== null): ?>
            <p>Nom : <strong><?= htmlspecialchars($user['nom'], ENT_QUOTES, 'UTF-8') ?></strong></p>
        <?php else: ?>
            <p>L’utilisateur « mereo » n’existe pas dans la base.</p>
        <?php endif; ?>
    </main>
</body>
</html>
