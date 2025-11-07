using Microsoft.AspNetCore.Builder;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Hosting;
using Microsoft.Extensions.Logging;

var builder = WebApplication.CreateBuilder(args);

// Disable logging for production-like setup
builder.Logging.ClearProviders();
builder.Logging.SetMinimumLevel(LogLevel.None);

// Configure services
builder.Services.ConfigureHttpJsonOptions(options =>
{
    options.SerializerOptions.WriteIndented = true;
});

var app = builder.Build();

// Configure middleware pipeline
if (app.Environment.IsDevelopment())
{
    app.UseDeveloperExceptionPage();
}

// Minimal API endpoint
app.MapGet("/", () => "Hello World!")
    .WithName("HelloWorld")
    .WithOpenApi();

// Configure to listen on port 5520
app.Urls.Add("http://0.0.0.0:5520");

app.Run();