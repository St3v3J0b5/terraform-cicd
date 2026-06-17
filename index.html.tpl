<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CI/CD avec Terraform</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0;
            padding: 20px;
        }
        .container {
            background: white;
            border-radius: 10px;
            padding: 40px;
            max-width: 600px;
            text-align: center;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
        }
        h1 { color: #667eea; }
        .success { color: #28a745; font-size: 48px; }
        .info { background: #e7f3ff; padding: 15px; border-radius: 5px; margin: 20px 0; }
        .footer { margin-top: 20px; font-size: 12px; color: #666; }
        code { background: #f4f4f4; padding: 2px 6px; border-radius: 3px; }
    </style>
</head>
<body>
    <div class="container">
        <div class="success">🚀</div>
        <h1>CI/CD avec Terraform</h1>
        <h2>GitHub Actions → AWS</h2>
        
        <div class="info">
            <p>✅ Déploiement automatisé réussi !</p>
            <p>Ce site a été déployé automatiquement par <strong>GitHub Actions</strong>.</p>
            <p>Bucket S3 : <code>${bucket_name}</code></p>
        </div>
        
        <p>Chaque <code>git push</code> sur la branche <code>main</code> déclenche :</p>
        <ul style="text-align: left;">
            <li>📦 Terraform init</li>
            <li>📋 Terraform plan</li>
            <li>🚀 Terraform apply</li>
        </ul>
        
        <div class="footer">
            <p>Déployé le : ${timestamp}</p>
            <p>🏗️ Infrastructure as Code | ☁️ AWS S3 | 🤖 GitHub Actions</p>
        </div>
    </div>
</body>
</html>
<p>🚀 Déployé avec succès via CI/CD !</p>
