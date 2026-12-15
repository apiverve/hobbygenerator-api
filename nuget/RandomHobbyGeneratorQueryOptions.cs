using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.RandomHobbyGenerator
{
    /// <summary>
    /// Query options for the Random Hobby Generator API
    /// </summary>
    public class RandomHobbyGeneratorQueryOptions
    {
        /// <summary>
        /// Category to pick from
        /// </summary>
        [JsonProperty("category")]
        public string Category { get; set; }

        /// <summary>
        /// Number of distinct hobbies to return (1-10)
        /// </summary>
        [JsonProperty("count")]
        public int? Count { get; set; }
    }
}
