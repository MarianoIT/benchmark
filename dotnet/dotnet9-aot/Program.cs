using Microsoft.AspNetCore.Builder;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Hosting;
using Microsoft.Extensions.Logging;
using System.Text.Json.Serialization;

var builder = WebApplication.CreateSlimBuilder(args);

// Disable logging for production-like setup
builder.Logging.ClearProviders();
builder.Logging.SetMinimumLevel(LogLevel.None);

// Configure JSON serialization for AOT
builder.Services.ConfigureHttpJsonOptions(options =>
{
    options.SerializerOptions.TypeInfoResolverChain.Insert(0, AppJsonSerializerContext.Default);
});

var app = builder.Build();

// Minimal API endpoint optimized for AOT
app.MapGet("/", () => "Hello World!")
    .WithName("HelloWorld");

// Configure to listen on port 5521
app.Urls.Add("http://0.0.0.0:5521");

app.Run();

[JsonSerializable(typeof(string))]
internal partial class AppJsonSerializerContext : JsonSerializerContext
{
}