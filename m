Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254576;
	b=RpC9DxMyi72/AleWEIE6p7x0cKkkm9QlkIibkIN+f1Oh+r5gYfKj/T7urpMOo/h2Ar0n
	 vkmn4TCGsujLgAhwlzamWXmOS3ajU78tIdz0XC11oPc9NjQNKH2hUNYoKNArh0f+mJ7th
	 FEu0HNrT8MOBo5iDKKMyUCqw9f/q/s+1YycyANfFv3/jE9BFfDdng7HUn0uwGccDazqG+
	 yOtyk4+B3m08RP8iyZNxvUQgwkbMcAfO8pSTv3fyBNFpNpApi82RIzP5hWiqQty0t8ZPY
	 SZlHiHqkMzLdkZgzPPOnh0D169nN0XsVRo8lDwU4wVkI/ENEqDhTaiwQ3xr/TYFkI0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254576;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=GAoRIHI3gyI9vDzN+7tCQeQ1lEywSjl5BmB8SFCmh9M=;
	b=Y7mOvDl+t1MXiFT18B9HlVPd0otFXewzFuG/cmUcOQWyE2Zj9a6dBsp9uyzgJqRKu8Lq
	 u+mdR/WpueRhS78oyod8LeNX0dIOraHfnp9Emu1lctRQ6tx6x4U50MCoVoWckTKU5vDO7
	 H0fHKTjvbWv5gLbpJ0SAvD6X2cqWA4M4bmxafn33w1KaHzaR3to5eDnyqgVcaUJW+w6NH
	 V7qtbe4juqnHWggcW3PfkwBeUVyjn65aDrNLqSS026ozs0J+prjVnMdr6REPb3cILkfNu
	 bXfb53ZQULFoTE6akvvAmxsiqq/562N4RjR+Fe84p+8vjJx8m6tJFTQf8cyj37qMH5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=at2aV7yY;
	arc=none smtp.remote-ip=91.218.175.121
Received: from mta0.migadu.com (out-121.mta0.migadu.com [91.218.175.121])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F8F606A339
	for <dm-devel@lists.linux.dev>; Mon, 14 Dec 2026 13:22:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F8F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=at2aV7yY
X-Envelope-To: dm-devel@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=YUXu/CK9pkiGKvWpbYaEAldd/HSW23WnnHCtTVTO43c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797254573; v=1; x=1797859373;
 b=at2aV7yYJ+rKWgsHH6nDjxuUP4nPU1aVEebEQFKv0+31jBL8QFRgxilQVNjhQ2M+7BXSKA5e
 KyrzZ9yd9TXuWcin/6LAVQ3TP4YPMTdiXC4bjbrfkpEpNkmZvoNzPTPmLVAP6tRtBL720FQ33g1
 CWzUW7CQ8hpjoyN7SQaq6YnI=
X-Envelope-To: dm-devel@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 5dae17ae511ef72e;
	Mon, 14 Dec 2026 13:22:52 +0000
X-Mizu-Trace-ID: 5dae17ae511ef72e
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 14 Dec 2026 08:22:48 -0500
Subject: [PATCH] dm-bufio: share the buffer slab caches between clients
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-feat-dm-bufio-slab-v1-1-2db259dd5789@linux.dev>
X-B4-Tracking: v=1; b=H4sIAKftH2sC/x3MSwqAMAwA0atI1gbaWAW9iriommrAH62KULy7x
 eVbzEQI7IUDNFkEz7cE2bcEnWcwzHabGGVMBlJUadIGHdsTxxX7y8mOYbE91q5URDWbwhSQwsO
 zk+eftt37fk6+ft5kAAAA
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

dm_bufio_client_create() creates a slab cache for struct dm_buffer and
the caller's auxiliary data for every client, and
dm_bufio_client_destroy() destroys it again. dm-verity, the thin-pool
metadata and the other bufio users create a client for each device.

kmem_cache_destroy() waits for in-flight kfree_rcu() calls and RCU
sheaves with rcu_barrier(), so removing such a device waits for RCU
callbacks only to tear down a cache of a size that the next device
creates again.

Keep one cache per auxiliary data size, create it the first time a
client asks for that size, share it between all clients and destroy it
when the module is unloaded. Reserved buffers stay on the per-client
reserved_buffers list, so one client cannot use up the reserve of
another.

On a 32-vCPU VM, removing a dm-verity and a thin-pool device on 1 GiB
null_blk disks, booting each kernel three times alternately, median of
the per-boot medians of 20 removals, range of the per-boot medians in
parentheses:

  target     before (ms)          after (ms)           change
  verity     57.85 (57.68-58.08)  48.35 (47.95-48.56)    -16%
  thin-pool  25.45 (25.44-26.52)  10.06 (10.04-10.08)    -60%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 drivers/md/dm-bufio.c | 64 +++++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 54 insertions(+), 10 deletions(-)

diff --git a/drivers/md/dm-bufio.c b/drivers/md/dm-bufio.c
index 3b66cf1cb9319..64e811244cddb 100644
--- a/drivers/md/dm-bufio.c
+++ b/drivers/md/dm-bufio.c
@@ -1074,6 +1074,20 @@ static LIST_HEAD(dm_bufio_all_clients);
  */
 static DEFINE_MUTEX(dm_bufio_clients_lock);
 
+/*
+ * Slab caches for struct dm_buffer, one per auxiliary data size, shared
+ * by all clients and kept until the module is unloaded, so that
+ * destroying a client does not wait for kmem_cache_destroy(). Protected
+ * by dm_bufio_clients_lock.
+ */
+struct dm_bufio_slab {
+	struct list_head list;
+	unsigned int aux_size;
+	struct kmem_cache *cache;
+};
+
+static LIST_HEAD(dm_bufio_slabs);
+
 static struct workqueue_struct *dm_bufio_wq;
 static struct work_struct dm_bufio_replacement_work;
 
@@ -2476,6 +2490,39 @@ static unsigned long dm_bufio_shrink_count(struct shrinker *shrink, struct shrin
 	return count;
 }
 
+static struct kmem_cache *dm_bufio_get_buffer_slab(unsigned int aux_size)
+{
+	struct kmem_cache *cache = NULL;
+	struct dm_bufio_slab *slab;
+	char slab_name[32];
+
+	mutex_lock(&dm_bufio_clients_lock);
+	list_for_each_entry(slab, &dm_bufio_slabs, list) {
+		if (slab->aux_size == aux_size) {
+			cache = slab->cache;
+			goto out;
+		}
+	}
+
+	slab = kmalloc_obj(*slab);
+	if (!slab)
+		goto out;
+	snprintf(slab_name, sizeof(slab_name), "dm_bufio_buffer-%u", aux_size);
+	slab->cache = kmem_cache_create(slab_name,
+					sizeof(struct dm_buffer) + aux_size,
+					0, SLAB_RECLAIM_ACCOUNT, NULL);
+	if (!slab->cache) {
+		kfree(slab);
+		goto out;
+	}
+	slab->aux_size = aux_size;
+	list_add(&slab->list, &dm_bufio_slabs);
+	cache = slab->cache;
+out:
+	mutex_unlock(&dm_bufio_clients_lock);
+	return cache;
+}
+
 /*
  * Create the buffering interface
  */
@@ -2555,14 +2602,7 @@ struct dm_bufio_client *dm_bufio_client_create(struct block_device *bdev, unsign
 			goto bad;
 		}
 	}
-	if (aux_size)
-		snprintf(slab_name, sizeof(slab_name), "dm_bufio_buffer-%u-%u",
-					aux_size, atomic_inc_return(&seqno));
-	else
-		snprintf(slab_name, sizeof(slab_name), "dm_bufio_buffer-%u",
-					atomic_inc_return(&seqno));
-	c->slab_buffer = kmem_cache_create(slab_name, sizeof(struct dm_buffer) + aux_size,
-					   0, SLAB_RECLAIM_ACCOUNT, NULL);
+	c->slab_buffer = dm_bufio_get_buffer_slab(aux_size);
 	if (!c->slab_buffer) {
 		r = -ENOMEM;
 		goto bad;
@@ -2611,7 +2651,6 @@ struct dm_bufio_client *dm_bufio_client_create(struct block_device *bdev, unsign
 		free_buffer(b);
 	}
 	kmem_cache_destroy(c->slab_cache);
-	kmem_cache_destroy(c->slab_buffer);
 	dm_io_client_destroy(c->dm_io);
 bad_dm_io:
 	mutex_destroy(&c->lock);
@@ -2661,7 +2700,6 @@ void dm_bufio_client_destroy(struct dm_bufio_client *c)
 
 	cache_destroy(&c->cache);
 	kmem_cache_destroy(c->slab_cache);
-	kmem_cache_destroy(c->slab_buffer);
 	dm_io_client_destroy(c->dm_io);
 	mutex_destroy(&c->lock);
 	if (c->no_sleep)
@@ -2888,10 +2926,16 @@ static int __init dm_bufio_init(void)
  */
 static void __exit dm_bufio_exit(void)
 {
+	struct dm_bufio_slab *slab, *tmp;
 	int bug = 0;
 
 	destroy_workqueue(dm_bufio_wq);
 
+	list_for_each_entry_safe(slab, tmp, &dm_bufio_slabs, list) {
+		kmem_cache_destroy(slab->cache);
+		kfree(slab);
+	}
+
 	if (dm_bufio_client_count) {
 		DMCRIT("%s: dm_bufio_client_count leaked: %d",
 			__func__, dm_bufio_client_count);

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-feat-dm-bufio-slab-9f50229e4343

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

