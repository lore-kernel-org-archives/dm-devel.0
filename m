Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341052;
	b=E04m7ukBmLdTx9HOpyXHSGnS8gwrUU6YUVcHa1DrxU0ZqfHayHx4zPZOIQOnE+tnenoa
	 4G6/vY4rycSIeiaQEr13NDDuisbYEOv3EkV71uKidI10Yk9Hxu9716DmfaL+lCeD5vKzi
	 yo9IO3LxJKz9H5xhtHj+H/+nNWCaZ/dyPfoyfEqzFsECsuxP+231ltCyvrWeEFUlpr9KU
	 f2Le8kvU8iyTW0jV8T4EomZQmjMEZCyyz4MY+Lv2LCcJFnEXu8miG7EYuEmr8V3c9VgV4
	 jEI59Nn3tmBv/gGVhak60m+0FZiKe0ZlgLUoqBqGbn4ab4XY5F0ONiQt0L/60c0VEGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341052;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=vAcgZ02S/1uvudPL9EXpd0ivLQUZnseE1RY1+A2FRC0=;
	b=MF9DZTp3f5k+PhJqk9kKEoCGUJJLmuyEeud5GmBZA2Aaws00JE9/b9QuZlGg2flStFwO
	 JzzH1dmmwUMsN+Ld6H5991dW56I1OmGGCHK32xgUsL1Uzv3eATRXutg2nSnqgPn1+bKkf
	 wIFG+fpZ2/XMDOPh7TyMviOhTAtlL34NiQeRPOIPB3+QmbB96RoLG2X3MX4siQXq7UOT4
	 9Bv77ECaXX5kgLHaf4Cuz4uqUt0i0cXu6nSZoYmx+DJWwoIr3cQ8T+RTr+DpggXYup3WY
	 aVN5AfpTDRkA3PWvaCsR5uTFR4uP5o5Fg2RAOLKSCGp1V2ML7sWJCbfgvoFpUfYfkBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oG8Jox+F;
	arc=none smtp.remote-ip=95.215.58.42
Received: from mta1.migadu.com (out-42.mta1.migadu.com [95.215.58.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF0F5606A31D
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 13:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF0F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oG8Jox+F
X-Envelope-To: dm-devel@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=6pSmYUWIkNvbFSLq+7Eri/X+BbqDI8kOWegyLj5kJpc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797341049; v=1; x=1797945849;
 b=oG8Jox+FW9xfBczh0Q9ieB5OfaoIcEtEFMZNq7m1oudZ/x8EG6O1TIRIKyWyETip7j34hV7H
 +vDocXVUR2AGmYEOYgLFQOkaA4sidTv/A+mmtgKy5O+kdq+bS6orApYaA5XeF9ZEsuJnDC4u8DJ
 zXt+KLyLojetLtS8XVnsorgo=
X-Envelope-To: dm-devel@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 41adc5b154431a11;
	Tue, 15 Dec 2026 13:24:09 +0000
X-Mizu-Trace-ID: 41adc5b154431a11
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Tue, 15 Dec 2026 08:24:04 -0500
Subject: [PATCH v2] dm-bufio: share the buffer slab caches between clients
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
Message-Id: <20261215-feat-dm-bufio-slab-v2-1-3d981cdfb7cb@linux.dev>
X-B4-Tracking: v=1; b=H4sIAHM/IWsC/32NQQ6CMBBFr0Jm7Rg6FLWuvIdhAXYqkyA1LTQYw
 t2tHMDle8l/f4XIQTjCtVghcJIofsxAhwIefTs+GcVmBirppEhpdNxOaF/YzU48xqHt0Li6JDK
 sK11BHr4DO1n26L3J3EucfPjsH0n97N9cUqiQbEe1sbY+X8xtkHFejpYTNNu2fQF8dDsTtAAAA
 A==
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
V1 -> V2:
- Protect the slab list with its own mutex instead of
  dm_bufio_clients_lock, which do_global_cleanup() takes from the
  reclaim workqueue (Sashiko review)
- Keep reclaim from issuing I/O while creating a cache under that
  mutex, which a table load for a suspended device may wait for

v1: https://lore.kernel.org/r/20261214-feat-dm-bufio-slab-v1-1-2db259dd5789@linux.dev
---
 drivers/md/dm-bufio.c | 73 ++++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 63 insertions(+), 10 deletions(-)

diff --git a/drivers/md/dm-bufio.c b/drivers/md/dm-bufio.c
index 3b66cf1cb9319..48c524bc29746 100644
--- a/drivers/md/dm-bufio.c
+++ b/drivers/md/dm-bufio.c
@@ -1074,6 +1074,20 @@ static LIST_HEAD(dm_bufio_all_clients);
  */
 static DEFINE_MUTEX(dm_bufio_clients_lock);
 
+/*
+ * Slab caches for struct dm_buffer, one per auxiliary data size, shared
+ * by all clients and kept until the module is unloaded, so that
+ * destroying a client does not wait for kmem_cache_destroy().
+ */
+struct dm_bufio_slab {
+	struct list_head list;
+	unsigned int aux_size;
+	struct kmem_cache *cache;
+};
+
+static LIST_HEAD(dm_bufio_slabs);
+static DEFINE_MUTEX(dm_bufio_slabs_lock);
+
 static struct workqueue_struct *dm_bufio_wq;
 static struct work_struct dm_bufio_replacement_work;
 
@@ -2476,6 +2490,48 @@ static unsigned long dm_bufio_shrink_count(struct shrinker *shrink, struct shrin
 	return count;
 }
 
+static struct kmem_cache *dm_bufio_get_buffer_slab(unsigned int aux_size)
+{
+	struct kmem_cache *cache = NULL;
+	struct dm_bufio_slab *slab;
+	unsigned int noio_flag;
+	char slab_name[32];
+
+	mutex_lock(&dm_bufio_slabs_lock);
+	list_for_each_entry(slab, &dm_bufio_slabs, list) {
+		if (slab->aux_size == aux_size) {
+			cache = slab->cache;
+			goto out;
+		}
+	}
+
+	/*
+	 * A table load for a suspended device may be waiting for this lock,
+	 * so keep reclaim from issuing I/O, possibly to that device, while
+	 * holding it.
+	 */
+	noio_flag = memalloc_noio_save();
+	slab = kmalloc_obj(*slab);
+	if (!slab)
+		goto out_restore;
+	snprintf(slab_name, sizeof(slab_name), "dm_bufio_buffer-%u", aux_size);
+	slab->cache = kmem_cache_create(slab_name,
+					sizeof(struct dm_buffer) + aux_size,
+					0, SLAB_RECLAIM_ACCOUNT, NULL);
+	if (!slab->cache) {
+		kfree(slab);
+		goto out_restore;
+	}
+	slab->aux_size = aux_size;
+	list_add(&slab->list, &dm_bufio_slabs);
+	cache = slab->cache;
+out_restore:
+	memalloc_noio_restore(noio_flag);
+out:
+	mutex_unlock(&dm_bufio_slabs_lock);
+	return cache;
+}
+
 /*
  * Create the buffering interface
  */
@@ -2555,14 +2611,7 @@ struct dm_bufio_client *dm_bufio_client_create(struct block_device *bdev, unsign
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
@@ -2611,7 +2660,6 @@ struct dm_bufio_client *dm_bufio_client_create(struct block_device *bdev, unsign
 		free_buffer(b);
 	}
 	kmem_cache_destroy(c->slab_cache);
-	kmem_cache_destroy(c->slab_buffer);
 	dm_io_client_destroy(c->dm_io);
 bad_dm_io:
 	mutex_destroy(&c->lock);
@@ -2661,7 +2709,6 @@ void dm_bufio_client_destroy(struct dm_bufio_client *c)
 
 	cache_destroy(&c->cache);
 	kmem_cache_destroy(c->slab_cache);
-	kmem_cache_destroy(c->slab_buffer);
 	dm_io_client_destroy(c->dm_io);
 	mutex_destroy(&c->lock);
 	if (c->no_sleep)
@@ -2888,10 +2935,16 @@ static int __init dm_bufio_init(void)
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

