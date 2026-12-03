Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325545;
	b=cK19NOEjwNCK9qwxcypC9+en9Im2MI6npnRtOaKenGUJ710rcOvgwrFB/UynGDw4LuIm
	 KvoB1a7eYWz2miYUh0GL+bXpnBim525r9cqw83KPJFFFpm8Z6WrKaW7xysfY30eSaynah
	 Errbwqp/2kbPTz6xBJ/1dpn2MV3ONBxp1GXzRjhtbfucQUXCpCeT9ntU27JF/E7Ag76wa
	 XaAdYbEDkgY1O6vjAD5QnYdTz2GUxZwB+M4SJjrstB3W9wUG3oXS8S/cYpk60t3NdHz4Z
	 sKvFdwz3Kq2buxw++nrkC2/qFOS+c2oiO6kuY6saNvLKv1hYtqRJizBu388kqv1Rx1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325545;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=+Jw5kSMbMCnu7b8ZA3ijYYXSoVF6foFiw7e6wFROozY=;
	b=lo4VHt7hO1HneBBz9VDQJfWzNyXSxWKmvpiNkz0h5f5dbAm8pKFND2n+ZstLS2asaCCC
	 8I5hTWNHreuAIsdOQjhik+kMjQRIRClDi/a7kpz/oAHsYwfuDisjwn4WciE1q0E7Qxq4k
	 jNCWOUpNTwl6zPcyfeYfJCQlnpSlIwU5UFeZE6HDUOzjJO7yWJ+PbKqlLkL6sNgShvrvz
	 i3ojMRrVE6DH4TO79JPMLWgzCBwJXVCe1xmKYjLBC6zldqu78fshHEWj0Da5SBWFGbyfX
	 oYNgC3GQlDdsu2TeeblkQ5J9M3Cwwr9GE0es5B3D+RH7t28uGgaQM6isWKwLMRi5ePQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iGEmx487;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC62606A6A8
	for <dm-devel@lists.linux.dev>; Thu,  3 Dec 2026 19:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCC62606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iGEmx487
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796325543;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+Jw5kSMbMCnu7b8ZA3ijYYXSoVF6foFiw7e6wFROozY=;
	b=iGEmx487UGClsH2aljYRj99FFHecEnfBTBTp1P5J8+/yIou/kmp80eyLmK6BtYaga/XUVb
	mfKfDzrUrNB/XJHPab0hENdFpb4szs7I8L/BcI1EOQw/5UB/oFaf8Ls7akseuEl1JSryBJ
	/fk1lsnDh9gIblEyCZ5P2X/zjDWvofY=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-519-eKCK7tljOpqMwueXc0ktUA-1; Thu,
 3 Dec 2026 19:19:00 +0000
X-MC-Unique: eKCK7tljOpqMwueXc0ktUA-1
X-Mimecast-MFC-AGG-ID: eKCK7tljOpqMwueXc0ktUA_1796325539
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 49B6C189F3BC;
	Thu,  3 Dec 2026 19:18:59 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E3F11195605B;
	Thu,  3 Dec 2026 19:18:56 +0000 (UTC)
From: Ming-Hung Tsai <mtsai@redhat.com>
To: dm-devel@lists.linux.dev
Cc: Mikulas Patocka <mpatocka@redhat.com>,
	Ben Marzinski <bmarzins@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Ming-Hung Tsai <mtsai@redhat.com>
Subject: [PATCH 3/3] dm: freeze the devices list of a complete table
Date: Fri,  4 Dec 2026 03:18:03 +0800
Message-ID: <20261203191803.33349-4-mtsai@redhat.com>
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
X-Mimecast-MFC-PROC-ID: EXjIrA5Hehay_ZORrR3Jv4qtmVhmtFx4Z-ID_UmJFxA_1796325539
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

dm_table_complete() builds t->bdevs once, assuming that the devices
list does not change afterwards. Nothing enforces this rule.
multipath_message() broke it by calling dm_get_device() and
dm_put_device() on a live table, until commit a48f6b82c5c4 ("dm mpath:
don't call dm_get_device in multipath_message") removed those calls.

To catch similar problems, add a devices_frozen flag that marks a
complete table, and make dm_get_device() and dm_put_device() warn and
reject the call when the flag is set. dm_table_destroy() clears the
flag first, so the target destructors can still put their devices.

Assisted-by: Claude Code:claude-opus-5-5
Signed-off-by: Ming-Hung Tsai <mtsai@redhat.com>
---
 drivers/md/dm-core.h  |  5 +++++
 drivers/md/dm-table.c | 13 +++++++++++++
 2 files changed, 18 insertions(+)

diff --git a/drivers/md/dm-core.h b/drivers/md/dm-core.h
index 7309778d1273..933ed65f274c 100644
--- a/drivers/md/dm-core.h
+++ b/drivers/md/dm-core.h
@@ -206,6 +206,11 @@ struct dm_table {
 	bool singleton:1;
 	/* set if all the targets in the table have "flush_bypasses_map" set */
 	bool flush_bypasses_map:1;
+	/*
+	 * Set from dm_table_complete() until dm_table_destroy(). The devices
+	 * list doesn't change during this time.
+	 */
+	bool devices_frozen:1;
 
 	/*
 	 * Indicates the rw permissions for the new logical device.  This
diff --git a/drivers/md/dm-table.c b/drivers/md/dm-table.c
index fbf46c37eafc..d2b539bdd016 100644
--- a/drivers/md/dm-table.c
+++ b/drivers/md/dm-table.c
@@ -184,6 +184,9 @@ void dm_table_destroy(struct dm_table *t)
 	if (!t)
 		return;
 
+	/* allow the destructors to put their devices */
+	t->devices_frozen = false;
+
 	/* free the indexes */
 	if (t->depth >= 2)
 		kvfree(t->index[t->depth - 2]);
@@ -353,6 +356,10 @@ int dm_get_device(struct dm_target *ti, const char *path, blk_mode_t mode,
 
 	BUG_ON(!t);
 
+	/* t->bdevs doesn't change after the table is complete */
+	if (WARN_ON_ONCE(t->devices_frozen))
+		return -EINVAL;
+
 	r = dm_devt_from_path(path, &dev);
 	if (r)
 		return r;
@@ -433,6 +440,10 @@ void dm_put_device(struct dm_target *ti, struct dm_dev *d)
 	struct list_head *devices = &ti->table->devices;
 	struct dm_dev_internal *dd;
 
+	/* t->bdevs doesn't change after the table is complete */
+	if (WARN_ON_ONCE(ti->table->devices_frozen))
+		return;
+
 	list_for_each_entry(dd, devices, list) {
 		if (dd->dm_dev == d) {
 			found = 1;
@@ -1515,6 +1526,8 @@ int dm_table_complete(struct dm_table *t)
 {
 	int r;
 
+	t->devices_frozen = true;
+
 	r = dm_table_build_bdevs(t);
 	if (r) {
 		DMERR("unable to allocate block device array");
-- 
2.49.0

