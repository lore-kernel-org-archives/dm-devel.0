Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220820;
	b=Pf+ZzOKSyipROn572nZ3OUNCWjSqllrDjcagDdNFeVeHiXWo4ZbEofQqwlMX26G/6vPJ
	 XKfMVMUaVE9S+0xCEyYEKVzI2bR+RpkUzncZD64iB0oNYm2m/QqOd9Bi26am02c7vwdX2
	 aNn9AmoIQIWZqBWOE2mxPq+DSiWM+l2AGicwn7E9yaSmDMIitAIIwYp2Flv14lIDZurRK
	 opoWKFM3EbVXywhgiGJArzy/4rIIiFMSp4lFdbBopRAaF3tfiNIvdpwDvwRQSo+4gmCn6
	 DTNJdq3XK2XL/i8GSyWJghVx8c7nF3ha/g7jgn282EF24fklUXlEQemsod5PTUkRc2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=R07wQDuSEiFWaUmcev05Bd8KTeDy6xX1sivgZ+Fi3tE=;
	b=PMeeTzMFiFOEUzMBIhE1gLlvzI64+vaz4QOtCeswysK+g+V7GG34cVzuuUUXgpw2V+d2
	 /xwf1I1TH7PAV3jirfcgNvNc27gLgFqYc7hIKWUl+Eguf0Wom3uNeMNCc54GlAuRkbeRv
	 ifE23lxj+w4hZtkcRvFBDfN6E7UEIG1kv5kr8sThwe7iCgk/4EPG8ZNyVxDobN8u1iPPG
	 9R1Pn4WcxVFBSmw6mtmOljVnplYL3X7Q0ztee6vKE9iUYNekfEEAgBZLzUwEi8cJBcbbD
	 juntgoSyxtOQj4dP82CFMFpvssmbUcIpm+WK8VsTLTlYE3VXZtfqvgea1E8AH4VwqUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=Gym1khz2;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A36B606A31A
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 17:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A36B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=Gym1khz2
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so33757175e9.1
        for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 09:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220819; x=1798825619; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R07wQDuSEiFWaUmcev05Bd8KTeDy6xX1sivgZ+Fi3tE=;
        b=Gym1khz2HAaZbi9rrZlpNOUgfqUkDcmXVh2WHXSGLyshRCU/CTIjtNOU4RPInEmayh
         LRHQXK9n7ju/2irf1bfVlV4Ar65fY5Idn9542e1hGup433rbpTFPHsEYiymGIbNL2bI1
         V2uhoaPN/q0MvS91ZkuTeuSAvRvamgcWABjDR+3YGDBZuQR/QcwuZvj9uuOKfRyq6LNc
         6cBoizST9I4EMsuqP22w1LnZuZtVchi/gI2u2/ehrvpKOEQidKMpMGn8G5wArJMZ/Kqp
         4pFyiU5yJ+2hcCTH1Ev5rWiUPw7cB5mqndIyCq+zfqGkf/WE89d2m+o533/Q9xIGVAzA
         5xPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220819; x=1798825619;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R07wQDuSEiFWaUmcev05Bd8KTeDy6xX1sivgZ+Fi3tE=;
        b=ggcjDiYFID+RsufDiGY7kk1SM5K/9DeKOLKnbXuVe5ZlIh6YI+UQso/3S82kXTf+Dw
         8fFz/jh6j4Iwrx3HtYWgk2gKw8hWSOiTZ5yWuGe12ByY6ZfPUy7EWlCMVUu9Tj27JOaj
         HINwbjYtFQ3XklLWD8X0f+khE4R4D4WRYfBTqevAivLDy78Vd1a2ZvxxqObzqeo6qpXI
         fFyPHFZu4NHMLufcIByT7jfBripf4TaFd/Vf9AU0aJeZJPSwt+itE78uibhLlL8zY9be
         CZRfhT4K8u73X1kDAtBbjxaTmpILYRefUnlD2oenLHkizbezuSWAMuufKs74MtDD2A0+
         RLXw==
X-Forwarded-Encrypted: i=1; AL+hErFIrXYupcuoBZHqGO6jkSPki35DIPvEM5IuTM9kqCUTA849s+sojbg9k4kXmrpNQG1jfq5bi2sATQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uH80LOh4de2kmL0QGE+PP3bwbR+bvukU1x3DMP+K+Nb93jlnf35
	xFHauP+4vhryGu1e2M4/LniRFwASGOhoLX/zUJ0vTryDqwv2LTH8hytuzstZ/YsPGMQ=
X-Gm-Gg: AZFdTZdBzszU6dztOMhBv4bjNuFBDt/WQohCxXpzzrK2+0epVeVIp2YeTjkOiTr9Nxk
	itbdALxfbiuvxmUBmFF/v1gSIRK0mv6bf22+X35yKSY/vexaaO5MvMUXVJHIgR5gxEZKCh2py43
	pDPl+PPbF4B0Czskbtru66fAvA27wrw/ruSRq6NzQ04BBR9+1pB5xjC2nbOLDloo7U/CmLoKrwS
	RNdy4f7I5CnoCFy708sozLaHlz+GiarwtJwUUS01PtB2UY0ZhRQQs+k93537vuML9ztxJbx8k2b
	nGuErIiZxttolOrBVS0X2cLC9938/HElmIQdrLhvj8wJi+gYtXm6mjYDtUxdqD4j0eDOJ9RhOFU
	KKvBtIcK13Ogv9m7bU83GHhmrcQgvyVwCbfDLvrBF6GVbtcKN94uI2iVBwnwy/w9Ir6i9FFWhZp
	JS8XtlSscwYKBdEzlwnEcAbz63qajK96B6TUS51UsJX8X9LU+SNYScIemM9G2fevHGYIKvmytXV
	QgUEbL1t93uQStRER2CQ0ye/79fcZF30iEQnm6H5+fe17rBpK4Bej7WtVA3Gt2dlpThYsrX1kp1
	vW7pAKRSefPjhF58YXUaBVcyoV4RzTP/u4Cym5ouOcMsvWLICYTUb49+j1KbntsQ5KkWZNeyGFa
	xlmjjrJqn2aaHOQ4V9s9LxA==
X-Received: by 2002:a05:600c:628f:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bdcf85c8e6mr217756265e9.1.1798220818874;
        Fri, 25 Dec 2026 09:46:58 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102afe0sm425640815e9.6.2026.12.25.09.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:46:58 -0800 (PST)
Date: Fri, 25 Dec 2026 18:46:57 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
Subject: [RFC PATCH 3/9] dm: support SEEK_DATA and SEEK_HOLE
Message-ID: <6c08429d2dd574338a75f3d6bc1b0268681b21e5.1798220518.git.lars.ellenberg@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798220518.git.lars.ellenberg@linbit.com>

lseek(SEEK_DATA/SEEK_HOLE) on a device-mapper device is not supported,
also when every target maps to storage that knows its holes.

Add ->seek_hole_data() to struct target_type and implement the block
device callback for bio-based devices. A table in which no target has
the callback is not supported (-EOPNOTSUPP, as for a driver without
the callback). Otherwise the walk starts at the target that holds the
start offset and asks each target with a target-relative offset. A
target without the callback, or one that returns -EOPNOTSUPP, is data.
When a target has no match, the walk continues with the next target,
so a hole that crosses a target boundary is found, and SEEK_HOLE does
not stop at a target without holes.

Add dm_bdev_seek_hole_data() for targets that forward the query to a
device. It reports the range past the end of that device as data, as
I/O there fails, also when the device shrinks during the query.

Request-based devices do not get the callback. The walk holds the live
table's SRCU read lock, so a table swap waits for a running query.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/md/dm.c               | 90 +++++++++++++++++++++++++++++++++++
 include/linux/device-mapper.h | 14 ++++++
 2 files changed, 104 insertions(+)

diff --git a/drivers/md/dm.c b/drivers/md/dm.c
index 27463872da0a..435370cfb7d5 100644
--- a/drivers/md/dm.c
+++ b/drivers/md/dm.c
@@ -410,6 +410,95 @@ static int dm_blk_getgeo(struct gendisk *disk, struct hd_geometry *geo)
 	return dm_get_geometry(md, geo);
 }
 
+/**
+ * dm_bdev_seek_hole_data - bdev_seek_hole_data() for a target's device
+ * @bdev:	device that a target maps to
+ * @pos:	byte offset into @bdev
+ * @whence:	%SEEK_DATA or %SEEK_HOLE
+ *
+ * I/O past the end of @bdev fails, for example after @bdev shrank, so that
+ * range is data. A device without hole support is all data.
+ *
+ * Return: the offset into @bdev of the first data or hole at or after @pos,
+ * %LLONG_MAX if there is none, or a negative error.
+ */
+loff_t dm_bdev_seek_hole_data(struct block_device *bdev, loff_t pos,
+			      int whence)
+{
+	loff_t size = bdev_nr_bytes(bdev);
+	loff_t ret;
+
+	ret = bdev_seek_hole_data(bdev, pos, whence);
+	if (ret == -EOPNOTSUPP)
+		return whence == SEEK_DATA ? pos : LLONG_MAX;
+	if (ret < 0 && ret != -ENXIO)
+		return ret;
+
+	/* before and after the query: a concurrent resize never adds a hole */
+	size = min(size, bdev_nr_bytes(bdev));
+	if (whence == SEEK_HOLE)
+		return ret == -ENXIO || ret >= size ? LLONG_MAX : ret;
+	if (ret == -ENXIO || ret > size)
+		ret = size;
+	return max(ret, pos);
+}
+EXPORT_SYMBOL_GPL(dm_bdev_seek_hole_data);
+
+static bool dm_table_reports_holes(struct dm_table *t)
+{
+	for (unsigned int i = 0; i < t->num_targets; i++)
+		if (dm_table_get_target(t, i)->type->seek_hole_data)
+			return true;
+	return false;
+}
+
+static loff_t dm_blk_seek_hole_data(struct gendisk *disk, loff_t pos,
+				    int whence)
+{
+	struct mapped_device *md = disk->private_data;
+	struct dm_target *ti;
+	struct dm_table *map;
+	loff_t begin, len, ret = -ENXIO;
+	int srcu_idx;
+
+	map = dm_get_live_table(md, &srcu_idx);
+	if (!map)
+		goto out;
+
+	ret = -EOPNOTSUPP;
+	if (!dm_table_reports_holes(map))
+		goto out;
+
+	ret = LLONG_MAX;
+	while ((ti = dm_table_find_target(map, pos >> SECTOR_SHIFT))) {
+		begin = (loff_t)ti->begin << SECTOR_SHIFT;
+		len = (loff_t)ti->len << SECTOR_SHIFT;
+
+		ret = -EOPNOTSUPP;
+		if (ti->type->seek_hole_data)
+			ret = ti->type->seek_hole_data(ti, pos - begin, whence);
+		if (ret == -EOPNOTSUPP)
+			ret = whence == SEEK_DATA ? pos - begin : len;
+		if (ret < 0)
+			goto out;
+		if (ret < len) {
+			ret = begin + max(ret, pos - begin);
+			goto out;
+		}
+
+		/* nothing found in this target, continue with the next one */
+		pos = begin + len;
+		ret = LLONG_MAX;
+		if (fatal_signal_pending(current)) {
+			ret = -EINTR;
+			goto out;
+		}
+	}
+out:
+	dm_put_live_table(md, srcu_idx);
+	return ret;
+}
+
 static int dm_prepare_ioctl(struct mapped_device *md, int *srcu_idx,
 			    struct block_device **bdev, unsigned int cmd,
 			    unsigned long arg, bool *forward)
@@ -3813,6 +3902,7 @@ static const struct block_device_operations dm_blk_dops = {
 	.ioctl = dm_blk_ioctl,
 	.getgeo = dm_blk_getgeo,
 	.report_zones = dm_blk_report_zones,
+	.seek_hole_data = dm_blk_seek_hole_data,
 	.get_unique_id = dm_blk_get_unique_id,
 	.pr_ops = &dm_pr_ops,
 	.owner = THIS_MODULE
diff --git a/include/linux/device-mapper.h b/include/linux/device-mapper.h
index cd4faaf5d427..512e06f35686 100644
--- a/include/linux/device-mapper.h
+++ b/include/linux/device-mapper.h
@@ -115,6 +115,17 @@ typedef int (*dm_report_zones_fn) (struct dm_target *ti,
 typedef int (*dm_report_zones_fn) (struct dm_target *dummy);
 #endif
 
+/*
+ * Find the next data (SEEK_DATA) or hole (SEEK_HOLE) at or after the byte
+ * offset @offset, relative to the start of @ti and below the target length.
+ * Returns a target-relative offset; a value at or past the target length
+ * means "none in this target". -EOPNOTSUPP means the target is all data.
+ * Holes must read as zeroes and have no storage allocated, as for
+ * bdev_seek_hole_data(). Without this callback, the target is all data.
+ */
+typedef loff_t (*dm_seek_hole_data_fn) (struct dm_target *ti, loff_t offset,
+					int whence);
+
 /*
  * These iteration functions are typically used to check (and combine)
  * properties of underlying devices.
@@ -216,6 +227,7 @@ struct target_type {
 	dm_message_fn message;
 	dm_prepare_ioctl_fn prepare_ioctl;
 	dm_report_zones_fn report_zones;
+	dm_seek_hole_data_fn seek_hole_data;
 	dm_busy_fn busy;
 	dm_iterate_devices_fn iterate_devices;
 	dm_io_hints_fn io_hints;
@@ -623,6 +635,8 @@ void dm_sync_table(struct mapped_device *md);
  * Queries
  */
 sector_t dm_table_get_size(struct dm_table *t);
+loff_t dm_bdev_seek_hole_data(struct block_device *bdev, loff_t pos,
+			      int whence);
 blk_mode_t dm_table_get_mode(struct dm_table *t);
 struct mapped_device *dm_table_get_md(struct dm_table *t);
 const char *dm_table_device_name(struct dm_table *t);
-- 
2.53.0

