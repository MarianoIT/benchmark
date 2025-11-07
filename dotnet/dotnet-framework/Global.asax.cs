using System.Web;
using System.Web.Http;
using System.Web.Routing;

namespace DotNetFrameworkApi
{
    public class Global : HttpApplication
    {
        protected void Application_Start()
        {
            GlobalConfiguration.Configure(WebApiConfig.Register);
        }
    }
}