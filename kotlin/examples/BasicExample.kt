// Example: credentials come from HITECHCLOUD_TOKEN.
// Run from your own project with the dependency vn.hitechcloud:hitechcloud-compute-kotlin:0.2.0.
package vn.hitechcloud.kotlin.compute.examples

import kotlinx.coroutines.runBlocking
import vn.hitechcloud.kotlin.compute.ApiException
import vn.hitechcloud.kotlin.compute.Compute

object BasicExample {
    @JvmStatic
    fun main(args: Array<String>): Unit = runBlocking {
        val client = Compute()
        try {
            val result = client.services.service()
            println(result)
        } catch (e: ApiException) {
            System.err.println("HTTP ${e.status} ${e.code ?: ""}: ${e.message}")
        }
    }
}
