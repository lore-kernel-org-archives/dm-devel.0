Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325527;
	b=EKSO7i1QxMBwnd1VzN1c0CRuxY8/J3tlRfj7du8+0ytqmvURmOgb5h5aEQAemIIwfh3r
	 uOb7o9MmMN12yrfQILySHTuuaPfAQ2f8B4AIT5TB2jg1u1VOa03snfp0324LXE3Nt2tiR
	 mST9rkCdzIcBV67ylwwmeeetz7xwJmHV2K0YVWQLpktZV9cgKlXmZmBTZnR4FCgcta137
	 EUasSws6JTIc4U3LOfyaoKxTWY5OwKkNcjmcWCKvcAOVmDdpTyfoUpiRV2hpZWD3v1Y+q
	 ExZpZFl5ZseE4cGRPCMGSbAEPGEsu+vINdFRvEbkXaDUBMiOgYCCA4fIniLIj8rOSyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325527;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=Nsm6SBPS82dhn11YJi9dwqZ0WDzpPqV9j8xOMbJt1tU=;
	b=lJp7XXISBb/1CQrwTcauykvyR7exHI4patXoaye8ZT/XNHra0+IFo48ZEWApn82FEp7i
	 tEspEs1hX/59Tft0DJkRA1GOjt8c/o5nWgVXnUyo9gqUwK+IapgPfYQ5n+JKuf4PIQQME
	 3crNu4+IsBKZXJht/OKaGLuz4QESsYctff8z4sFpGXETymCb6ozOo2bQhXDEfMlx7/ItA
	 7p21xBlOKtSqEZnGjhB2baFU7w3I5ArHY2BWG5QzleVrUg3g0Hv3EcaS57+N7LcoC1t7J
	 saASrHpSacn4Ve7Y5OEDpSRFUV7M+5m79STIMr4vddukb04HZlkA9CwO6e7/N/Qt18g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RTTl1UMj;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D85606A682
	for <dm-devel@lists.linux.dev>; Thu,  3 Dec 2026 19:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D85606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RTTl1UMj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796325525;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Nsm6SBPS82dhn11YJi9dwqZ0WDzpPqV9j8xOMbJt1tU=;
	b=RTTl1UMjUHN9r9EThBiB29MXJCtpTX1TZb8IxUMs3RC63a2j0tQRx13SoyWuHA9FUFYVVK
	uxEpzRtK8HENtmPSgDEWVTyxPM4ldxQRNYjeXxPUxTmgE9DUwI3pqezRAt2dUuhImGBiXE
	JCZT6l4y+6F1yG5lxJD2i801OFjGCuk=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-55-SFbNeBWDNbaobog4pYlF7w-1; Thu,
 3 Dec 2026 19:18:40 +0000
X-MC-Unique: SFbNeBWDNbaobog4pYlF7w-1
X-Mimecast-MFC-AGG-ID: SFbNeBWDNbaobog4pYlF7w_1796325519
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 48BC318FE27B;
	Thu,  3 Dec 2026 19:18:39 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E4D77195605B;
	Thu,  3 Dec 2026 19:18:36 +0000 (UTC)
From: Ming-Hung Tsai <mtsai@redhat.com>
To: dm-devel@lists.linux.dev
Cc: Mikulas Patocka <mpatocka@redhat.com>,
	Ben Marzinski <bmarzins@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Ming-Hung Tsai <mtsai@redhat.com>
Subject: [PATCH 2/3] dm: keep one dm_dev_internal per device and mode
Date: Fri,  4 Dec 2026 03:18:02 +0800
Message-ID: <20261203191803.33349-3-mtsai@redhat.com>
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
X-Mimecast-MFC-PROC-ID: YymVw4ytoiepK76RDPI37oSda72Iw1eMhqSxEfYKW0I_1796325519
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Commit c834161ded1a ("dm: fix use-after-free when dm_get_device()
widens the open mode") lets a table open a device with more than one
mode. It keeps one dm_dev_internal per device, and nests a list of
struct dm_dev_ref inside it, one per mode. The nesting costs a second
allocation for every device of every table, nested loops in
dm_put_device() and free_devices(), and a block_device pointer in
dm_dev_internal that must match the opens below it.

Since the previous patch, the users that need distinct devices read
t->bdevs, so t->devices no longer needs one entry per device. Remove
the nesting and key the entries by device and mode, like the
table_devices of a mapped_device:

- dm_get_device() reuses an entry of the same device when the entry's
  mode covers the requested mode. Otherwise, it adds a new entry that
  opens the device with the requested mode. It never reopens or frees a
  dm_dev that it has returned, so each dm_dev stays valid until the
  matching dm_put_device().
- dm_put_device() and free_devices() go back to their code before
  dm_dev_ref was added: a single loop over t->devices, and
  dm_put_device() finds the entry by its dm_dev pointer.
- dm_table_build_bdevs() skips duplicate block devices, because a
  device can now have more than one entry.

The reference counting of table_device does not change. Each
dm_dev_internal maps to its own table_device, as each dm_dev_ref did
before. So a table holds each table_device at most once, and
table_device->count still counts the tables that use it. This corrects
the note at the end of the commit message of c834161ded1a.

No functional change intended. The DM_TABLE_DEPS output keeps the
order that it had before c834161ded1a, except for a device that the
table opens read-only and then read-write. That device now takes the
position of its read-write entry.

Assisted-by: Claude Code:claude-opus-5-5
Signed-off-by: Ming-Hung Tsai <mtsai@redhat.com>
---
 drivers/md/dm-table.c | 129 ++++++++++++++++--------------------------
 drivers/md/dm.h       |  18 +-----
 2 files changed, 49 insertions(+), 98 deletions(-)

diff --git a/drivers/md/dm-table.c b/drivers/md/dm-table.c
index 23e8b5819b24..fbf46c37eafc 100644
--- a/drivers/md/dm-table.c
+++ b/drivers/md/dm-table.c
@@ -165,16 +165,14 @@ int dm_table_create(struct dm_table **result, blk_mode_t mode,
 
 static void free_devices(struct list_head *devices, struct mapped_device *md)
 {
-	struct dm_dev_internal *dd, *dd_next;
-	struct dm_dev_ref *ref, *ref_next;
-
-	list_for_each_entry_safe(dd, dd_next, devices, list) {
-		list_for_each_entry_safe(ref, ref_next, &dd->refs, list) {
-			DMWARN("%s: dm_table_destroy: dm_put_device call missing for %s",
-			       dm_device_name(md), ref->dm_dev->name);
-			dm_put_table_device(md, ref->dm_dev);
-			kfree(ref);
-		}
+	struct list_head *tmp, *next;
+
+	list_for_each_safe(tmp, next, devices) {
+		struct dm_dev_internal *dd =
+		    list_entry(tmp, struct dm_dev_internal, list);
+		DMWARN("%s: dm_table_destroy: dm_put_device call missing for %s",
+		       dm_device_name(md), dd->dm_dev->name);
+		dm_put_table_device(md, dd->dm_dev);
 		kfree(dd);
 	}
 }
@@ -214,34 +212,22 @@ void dm_table_destroy(struct dm_table *t)
 }
 
 /*
- * See if we've already got a device in the list.
+ * See if we've already got the device in the list, opened with a mode
+ * that covers the requested one.
  */
-static struct dm_dev_internal *find_device(struct list_head *l, dev_t dev)
+static struct dm_dev_internal *find_device(struct list_head *l, dev_t dev,
+					   blk_mode_t mode)
 {
 	struct dm_dev_internal *dd;
 
 	list_for_each_entry(dd, l, list)
-		if (dd->bdev->bd_dev == dev)
+		if (dd->dm_dev->bdev->bd_dev == dev &&
+		    (dd->dm_dev->mode & mode) == mode)
 			return dd;
 
 	return NULL;
 }
 
-/*
- * See if the device is already open with a mode that covers the
- * requested one.
- */
-static struct dm_dev_ref *find_ref(struct dm_dev_internal *dd, blk_mode_t mode)
-{
-	struct dm_dev_ref *ref;
-
-	list_for_each_entry(ref, &dd->refs, list)
-		if ((ref->dm_dev->mode & mode) == mode)
-			return ref;
-
-	return NULL;
-}
-
 /*
  * If possible, this checks an area of a destination device is invalid.
  */
@@ -363,7 +349,6 @@ int dm_get_device(struct dm_target *ti, const char *path, blk_mode_t mode,
 	int r;
 	dev_t dev;
 	struct dm_dev_internal *dd;
-	struct dm_dev_ref *ref;
 	struct dm_table *t = ti->table;
 
 	BUG_ON(!t);
@@ -375,47 +360,26 @@ int dm_get_device(struct dm_target *ti, const char *path, blk_mode_t mode,
 	if (dev == disk_devt(t->md->disk))
 		return -EINVAL;
 
-	dd = find_device(&t->devices, dev);
-	if (dd) {
-		ref = find_ref(dd, mode);
-		if (ref) {
-			refcount_inc(&ref->count);
-			goto out;
-		}
-	} else {
+	dd = find_device(&t->devices, dev, mode);
+	if (!dd) {
 		dd = kmalloc_obj(*dd);
 		if (!dd)
 			return -ENOMEM;
-		INIT_LIST_HEAD(&dd->refs);
-	}
-
-	ref = kmalloc_obj(*ref);
-	if (!ref) {
-		r = -ENOMEM;
-		goto bad;
-	}
 
-	r = dm_get_table_device(t->md, dev, mode, &ref->dm_dev);
-	if (r) {
-		kfree(ref);
-		goto bad;
-	}
-	refcount_set(&ref->count, 1);
+		r = dm_get_table_device(t->md, dev, mode, &dd->dm_dev);
+		if (r) {
+			kfree(dd);
+			return r;
+		}
 
-	/* A device in the list always has at least one ref */
-	if (list_empty(&dd->refs)) {
-		dd->bdev = ref->dm_dev->bdev;
+		refcount_set(&dd->count, 1);
 		list_add(&dd->list, &t->devices);
+		goto out;
 	}
-	list_add_tail(&ref->list, &dd->refs);
+	refcount_inc(&dd->count);
 out:
-	*result = ref->dm_dev;
+	*result = dd->dm_dev;
 	return 0;
-
-bad:
-	if (list_empty(&dd->refs))
-		kfree(dd);
-	return r;
 }
 EXPORT_SYMBOL(dm_get_device);
 
@@ -465,28 +429,23 @@ static int dm_set_device_limits(struct dm_target *ti, struct dm_dev *dev,
  */
 void dm_put_device(struct dm_target *ti, struct dm_dev *d)
 {
+	int found = 0;
 	struct list_head *devices = &ti->table->devices;
 	struct dm_dev_internal *dd;
-	struct dm_dev_ref *ref;
-
-	list_for_each_entry(dd, devices, list)
-		list_for_each_entry(ref, &dd->refs, list)
-			if (ref->dm_dev == d)
-				goto found;
 
-	DMERR("%s: device %s not in table devices list",
-	      dm_device_name(ti->table->md), d->name);
-	return;
-
-found:
-	if (!refcount_dec_and_test(&ref->count))
+	list_for_each_entry(dd, devices, list) {
+		if (dd->dm_dev == d) {
+			found = 1;
+			break;
+		}
+	}
+	if (!found) {
+		DMERR("%s: device %s not in table devices list",
+		      dm_device_name(ti->table->md), d->name);
 		return;
-
-	dm_put_table_device(ti->table->md, d);
-	list_del(&ref->list);
-	kfree(ref);
-
-	if (list_empty(&dd->refs)) {
+	}
+	if (refcount_dec_and_test(&dd->count)) {
+		dm_put_table_device(ti->table->md, d);
 		list_del(&dd->list);
 		kfree(dd);
 	}
@@ -1534,8 +1493,16 @@ static int dm_table_build_bdevs(struct dm_table *t)
 	if (!t->bdevs)
 		return -ENOMEM;
 
-	list_for_each_entry(dd, &t->devices, list)
-		t->bdevs[t->num_bdevs++] = dd->bdev;
+	list_for_each_entry(dd, &t->devices, list) {
+		struct block_device *bdev = dd->dm_dev->bdev;
+		unsigned int i;
+
+		for (i = 0; i < t->num_bdevs; i++)
+			if (t->bdevs[i] == bdev)
+				break;
+		if (i == t->num_bdevs)
+			t->bdevs[t->num_bdevs++] = bdev;
+	}
 
 	return 0;
 }
diff --git a/drivers/md/dm.h b/drivers/md/dm.h
index 34f58060243f..7a795979ec72 100644
--- a/drivers/md/dm.h
+++ b/drivers/md/dm.h
@@ -37,26 +37,10 @@
 
 /*
  * List of devices that a metadevice uses and should open/close.
- * There is one dm_dev_internal per device. It holds one dm_dev_ref
- * for each mode that the targets opened the device with.
  */
 struct dm_dev_internal {
 	struct list_head list;
-	struct block_device *bdev;
-	struct list_head refs;
-};
-
-/*
- * One open of a device with one mode, shared by the targets of a table.
- * dm_get_device() reuses a dm_dev_ref whose mode covers the requested
- * mode, and adds a new one only when none does. So the dm_dev_refs of
- * a device have different modes, and a table holds each table_device
- * at most once. table_device->count is still the number of tables that
- * use the table_device.
- */
-struct dm_dev_ref {
-	struct list_head list;
-	refcount_t count;	/* dm_get_device() calls that returned dm_dev */
+	refcount_t count;
 	struct dm_dev *dm_dev;
 };
 
-- 
2.49.0

