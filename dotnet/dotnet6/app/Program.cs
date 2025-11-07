using Microsoft.Extensions.Logging;

var builder = WebApplication.CreateBuilder(args);

// Disable logging for production-like setup
builder.Logging.ClearProviders();
builder.Logging.SetMinimumLevel(LogLevel.None);

var app = builder.Build();

app.MapGet("/", () =>
{
    return "Hello World!";
});

app.Run();
