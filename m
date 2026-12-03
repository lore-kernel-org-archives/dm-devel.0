Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325511;
	b=d+FRS5ZH05R9Tqdhj4wJVoPQd+YqGaw/ej214t1sEbXMhh96voVGAdITmz2qGpA9VSfT
	 9SqDxZmUhJTFPD/+VaLrDo0AlBhNqfvrausos4vksj6+ZnfKe3M/iWteNnHYK9qsCZFUb
	 l+mwBhothu2HA14SJq3tIOuFdwV4p6L547kjWjfJSMm5q1LdQ4tuW2JtBh5zdgRTrPzCG
	 NS6SMG5QupsCgYBlA/12+IZ1XWQYV3emazJOJ2+Au5FyPEvYZng0Q/Idsp/Z+fDpEEMAF
	 lI6XXwzll7zDQyotsyA+361izbO2yryxJAELDZJJonO6GrSPrx/d4YfQt6fMWKyyl1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325511;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=t4AvROenxY6ZAR9T4fc71X1XxKnLCptA13Xtloy7RfE=;
	b=bOvlux37ng8C6rNr6TifNGoiW5W5h+bQnBViLBtliZjbQKzW11X9zdDZIiAJQFZm+qNC
	 TPF/J/74NyZFB6hc4iTLI9bKOCGWlduKvJ5ikriM8DYZqYKjNBRuKSOThsXpPFYuS9YuU
	 kEPLLqyDazBE9xWWuSOzH+RYmJxr8GTALiZynB5loe8z6adgbONwAjDjUDFKENMBNPd7g
	 D2jPoIxS2zHwyR+dvoHt7ghsHR+PPEQSrdQtQx/Yu+9+spiwlh4A35QpR7c5RSQs+ZZ7m
	 48uZP5O6IdEnQbriFtNbXDd0Nr3mXmo+xysYOc4NTpur+ujFDSfUFPhHadzQAYPpsMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VzDb6Znj;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04571606A334
	for <dm-devel@lists.linux.dev>; Thu,  3 Dec 2026 19:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04571606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VzDb6Znj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796325511;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=t4AvROenxY6ZAR9T4fc71X1XxKnLCptA13Xtloy7RfE=;
	b=VzDb6ZnjZ3ZV/oo7ES667emahW0SUbFeilcOrGjXv9/ArXt1MXsZj5G4msZi96jtLHFTkq
	3JWy2Xs7Y6rcgfoMTDOaQ5gNO0EBOz5f7D3kOZYcSr4YRkUxfb5QEyd93eU31uDpXrX4SD
	FwciUqpMzV2cQ+0iJ4rvNhmkcREBJQ0=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-15-HX9l3BsxMu-xyaexGqnYEA-1; Thu,
 3 Dec 2026 19:18:26 +0000
X-MC-Unique: HX9l3BsxMu-xyaexGqnYEA-1
X-Mimecast-MFC-AGG-ID: HX9l3BsxMu-xyaexGqnYEA_1796325506
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E3E38188C396;
	Thu,  3 Dec 2026 19:18:25 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 703A7195605B;
	Thu,  3 Dec 2026 19:18:23 +0000 (UTC)
From: Ming-Hung Tsai <mtsai@redhat.com>
To: dm-devel@lists.linux.dev
Cc: Mikulas Patocka <mpatocka@redhat.com>,
	Ben Marzinski <bmarzins@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Ming-Hung Tsai <mtsai@redhat.com>
Subject: [PATCH 1/3] dm: build the table's device set in dm_table_complete()
Date: Fri,  4 Dec 2026 03:18:01 +0800
Message-ID: <20261203191803.33349-2-mtsai@redhat.com>
In-Reply-To: <20261203191803.33349-1-mtsai@redhat.com>
References: <20261203191803.33349-1-mtsai@redhat.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: zvzPXbxpzXNyUOxwTsDrpNeu18Q_C4ka6B1Ro3Bl0z4_1796325506
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

A table's devices list cannot hold two entries for one device, because
some users, such as DM_TABLE_DEPS, need each block device only once.
To keep this rule, commit c834161ded1a ("dm: fix use-after-free when
dm_get_device() widens the open mode") had to nest a list of dm_dev_ref
inside each dm_dev_internal. The nesting adds a level of indirection.
To simplify the design, build a separate set of distinct block devices
for these users, so that the devices list can hold more than one entry
per device.

This set needs to be built only once, because a table's devices list
does not change while the table is in use: dm_get_device() and
dm_put_device() are called only from target constructors and
destructors. See commit 4550a71b179b ("Revert "dm: fix a race condition
in retrieve_deps""). Based on this rule, collect the block devices into
an array in dm_table_complete(), and let the users read the array
instead of the devices list. This separates the devices that a table
sends I/O to from the device references that the table holds.

Three places need the distinct block devices that a table maps to:

- __send_empty_flush() sends one flush bio to each device when
  flush_bypasses_map is set.
- dm_split_and_process_bio() sends a flush with data directly to the
  device when the table has only one device.
- retrieve_deps() reports the devices to userspace for DM_TABLE_DEPS.

The next patch can then simplify how the references are kept, without
touching these users.

Also update the comment about t->devices_lock in __send_empty_flush()
since the lock was removed.

No functional change intended.

Assisted-by: Claude Code:claude-opus-5-5
Signed-off-by: Ming-Hung Tsai <mtsai@redhat.com>
---
 drivers/md/dm-core.h  |  7 +++++++
 drivers/md/dm-ioctl.c | 15 +++------------
 drivers/md/dm-table.c | 32 ++++++++++++++++++++++++++++++++
 drivers/md/dm.c       | 20 ++++++++------------
 4 files changed, 50 insertions(+), 24 deletions(-)

diff --git a/drivers/md/dm-core.h b/drivers/md/dm-core.h
index a3b8ad6e1c42..7309778d1273 100644
--- a/drivers/md/dm-core.h
+++ b/drivers/md/dm-core.h
@@ -216,6 +216,13 @@ struct dm_table {
 	/* a list of devices used by this table */
 	struct list_head devices;
 
+	/*
+	 * The distinct block devices in the devices list. They are set by
+	 * dm_table_complete() and don't change afterwards.
+	 */
+	unsigned int num_bdevs;
+	struct block_device **bdevs;
+
 	/* events get handed up using this callback */
 	void (*event_fn)(void *data);
 	void *event_context;
diff --git a/drivers/md/dm-ioctl.c b/drivers/md/dm-ioctl.c
index 4a7cb0926c17..a56792723974 100644
--- a/drivers/md/dm-ioctl.c
+++ b/drivers/md/dm-ioctl.c
@@ -1765,20 +1765,12 @@ static int table_clear(struct file *filp, struct dm_ioctl *param, size_t param_s
 static void retrieve_deps(struct dm_table *table,
 			  struct dm_ioctl *param, size_t param_size)
 {
-	unsigned int count = 0;
-	struct list_head *tmp;
+	unsigned int count = table->num_bdevs;
 	size_t len, needed;
-	struct dm_dev_internal *dd;
 	struct dm_target_deps *deps;
 
 	deps = get_result_buffer(param, param_size, &len);
 
-	/*
-	 * Count the devices.
-	 */
-	list_for_each(tmp, dm_table_get_devices(table))
-		count++;
-
 	/*
 	 * Check we have enough space.
 	 */
@@ -1792,9 +1784,8 @@ static void retrieve_deps(struct dm_table *table,
 	 * Fill in the devices.
 	 */
 	deps->count = count;
-	count = 0;
-	list_for_each_entry(dd, dm_table_get_devices(table), list)
-		deps->dev[count++] = huge_encode_dev(dd->bdev->bd_dev);
+	for (unsigned int i = 0; i < count; i++)
+		deps->dev[i] = huge_encode_dev(table->bdevs[i]->bd_dev);
 
 	param->data_size = param->data_start + needed;
 }
diff --git a/drivers/md/dm-table.c b/drivers/md/dm-table.c
index 48f25ab6b7fa..23e8b5819b24 100644
--- a/drivers/md/dm-table.c
+++ b/drivers/md/dm-table.c
@@ -203,6 +203,7 @@ void dm_table_destroy(struct dm_table *t)
 	kvfree(t->highs);
 
 	/* free the device list */
+	kvfree(t->bdevs);
 	free_devices(&t->devices, t->md);
 
 	dm_free_md_mempools(t->mempools);
@@ -1514,6 +1515,31 @@ static void dm_update_crypto_profile(struct request_queue *q,
 
 #endif /* !CONFIG_BLK_INLINE_ENCRYPTION */
 
+/*
+ * Collect the distinct block devices of the table. The devices list only
+ * changes while the targets are constructed or destroyed, so the result
+ * stays valid while the table can be used for I/O.
+ */
+static int dm_table_build_bdevs(struct dm_table *t)
+{
+	struct dm_dev_internal *dd;
+	unsigned int n = 0;
+
+	list_for_each_entry(dd, &t->devices, list)
+		n++;
+	if (!n)
+		return 0;
+
+	t->bdevs = kvmalloc_objs(*t->bdevs, n);
+	if (!t->bdevs)
+		return -ENOMEM;
+
+	list_for_each_entry(dd, &t->devices, list)
+		t->bdevs[t->num_bdevs++] = dd->bdev;
+
+	return 0;
+}
+
 /*
  * Prepares the table for use by building the indices,
  * setting the type, and allocating mempools.
@@ -1522,6 +1548,12 @@ int dm_table_complete(struct dm_table *t)
 {
 	int r;
 
+	r = dm_table_build_bdevs(t);
+	if (r) {
+		DMERR("unable to allocate block device array");
+		return r;
+	}
+
 	r = dm_table_determine_type(t);
 	if (r) {
 		DMERR("unable to determine table type");
diff --git a/drivers/md/dm.c b/drivers/md/dm.c
index 38eaae8ac9b4..9df67d18ceb7 100644
--- a/drivers/md/dm.c
+++ b/drivers/md/dm.c
@@ -1570,14 +1570,12 @@ static void __send_empty_flush(struct clone_info *ci)
 		}
 	} else {
 		/*
-		 * Note that there's no need to grab t->devices_lock here
-		 * because the targets that support flush optimization don't
-		 * modify the list of devices.
+		 * Note that there's no need for locking here because
+		 * t->bdevs doesn't change after the table is complete.
 		 */
-		struct list_head *devices = dm_table_get_devices(t);
 		unsigned int len = 0;
-		struct dm_dev_internal *dd;
-		list_for_each_entry(dd, devices, list) {
+
+		for (unsigned int i = 0; i < t->num_bdevs; i++) {
 			struct bio *clone;
 			/*
 			 * Note that the structure dm_target_io is not
@@ -1588,7 +1586,7 @@ static void __send_empty_flush(struct clone_info *ci)
 			 */
 			clone = alloc_tio(ci, NULL, 0, &len, GFP_NOIO);
 			atomic_add(1, &ci->io->io_count);
-			bio_set_dev(clone, dd->bdev);
+			bio_set_dev(clone, t->bdevs[i]);
 			clone->bi_end_io = clone_endio;
 			dm_submit_bio_remap(clone, NULL);
 		}
@@ -2026,11 +2024,9 @@ static void dm_split_and_process_bio(struct mapped_device *md,
 		 * linear target or multiple linear targets pointing to the same
 		 * device), we can send the flush with data directly to it.
 		 */
-		if (bio->bi_iter.bi_size && map->flush_bypasses_map) {
-			struct list_head *devices = dm_table_get_devices(map);
-			if (devices->next == devices->prev)
-				goto send_preflush_with_data;
-		}
+		if (bio->bi_iter.bi_size && map->flush_bypasses_map &&
+		    map->num_bdevs == 1)
+			goto send_preflush_with_data;
 		if (bio->bi_iter.bi_size)
 			io->requeue_flush_with_data = true;
 		__send_empty_flush(&ci);
-- 
2.49.0

