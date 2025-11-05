# Script to create GitHub repository and push code
param(
    [Parameter(Mandatory=$true)]
    [string]$Token
)

Write-Host "Creating GitHub repository 'cl1'..."

# Create repository using GitHub API
$headers = @{
    'Authorization' = "token $Token"
    'Accept' = 'application/vnd.github.v3+json'
}

$body = @{
    name = 'cl1'
    description = 'ML and DMV project files with code and notes'
    private = $false  # Public repository
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri 'https://api.github.com/user/repos' -Method Post -Headers $headers -Body $body -ContentType 'application/json'
    Write-Host "✅ Repository created successfully!"
    Write-Host "Repository URL: $($response.html_url)"
    
    # Push code
    Write-Host "`nPushing code to repository..."
    git push -u origin main
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Code pushed successfully!"
        Write-Host "Your repository is now live at: $($response.html_url)"
    }
} catch {
    Write-Host "❌ Error: $($_.Exception.Message)"
    if ($_.Exception.Response) {
        $reader = New-Object System.IO.StreamReader($_.Exception.Response.GetResponseStream())
        $responseBody = $reader.ReadToEnd()
        Write-Host "Response: $responseBody"
    }
}

