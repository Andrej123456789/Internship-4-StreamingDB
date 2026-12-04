$files = @(
    "title.sql",
    "genre.sql",
    "person.sql",
    "subscription_plan.sql",
    "streaming_user.sql",
    "employee.sql",
    "title_genre.sql",
    "season.sql",
    "title_person.sql",
    "title_role.sql",
    "streaming_subscription.sql",
    "episode.sql",
    "order_item.sql",
    "streaming_order.sql",
    "review.sql",
    "premium.sql"
)

foreach ($file in $files) {
    if (Test-Path $file) {
        Write-Host "`nExecuting $file..." -ForegroundColor Cyan

        psql -v ON_ERROR_STOP=1 -U postgres -d "Internship-4-StreamingDB" -f $file

        if ($LASTEXITCODE -ne 0) {
            Write-Host "ERROR: Failed executing $file. Stopping." -ForegroundColor Red
            break
        }
    }
    else {
        Write-Host "WARNING: $file not found. Skipping." -ForegroundColor Yellow
    }
}
