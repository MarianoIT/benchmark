using System.Web.Http;

namespace DotNetFrameworkApi.Controllers
{
    public class HomeController : ApiController
    {
        [HttpGet]
        [Route("")]
        public IHttpActionResult Get()
        {
            return Ok("Hello World!");
        }
    }
}