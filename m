Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143717;
	b=1JMK87H3SMdFKo0AASm8LCf5C9rLPrUHk++Hw4k41Yg29gtbLsHMMtqCPa7BOwksBNs3
	 Wg5LS0HmIaZEAcu7G3sUQvBgTk9BuybIWfc/3QmNay0+CHRG+hWI6GWX1V7mD8Qf8sUyk
	 7K1N/4WTu5cDS0mUaOXk+7DKYg0IEgQdYjtw8TMicmRy9ug8JbuZpXoLRqlq2kfDlPpGj
	 NmKzcziUPiCnDRTn2ZRVV6mBvbQg0ysSLAuxlwK3F9cF7rujdPZmxZDGcUkgXD/j9bCRw
	 ZFyUrkJ0BcjlSgX2a4lJUuoThkctRahcbbesEXLH4uXECCd7vUERQkk8cKTOqvajnig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143717;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=fp+vrr0/yevBLbUNi6jzjONn7Y8IbTFSuAkoTNIedmo=;
	b=WdOt5/Gm5In0tTd28hlUqPnalm4Ek3lHxz5FbwAHaosof0S1PF00sTzDX8riLjinPShL
	 PMtCtZ+2rt/PGYMSWHhZUphWSMWvjC5mbkYnQk1hUOXCTN5MqHSF7Eoax5Jftx+tRFU/P
	 +g274eTVEmWdM5kCbzQts4IuOxOdcaFyGyNCARju8Gtk6NzGveaVCR9LaZx3Go/23kQRk
	 AEbC86U2Hp26V6wyjmLJsZI/6mi7FF8xSwRYlZEOwZni/peos3ZxaXH0Yr4MLEZzKu13B
	 nEnzduIS0WEx/ExHdk/+GppEfRwKXbhaj1Gr60o6s4JlTB3/4WlvlhuNiukOB9DH+3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q1wA5NS3;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43646606A31A
	for <dm-devel@lists.linux.dev>; Thu, 24 Dec 2026 20:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43646606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q1wA5NS3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798143715;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=fp+vrr0/yevBLbUNi6jzjONn7Y8IbTFSuAkoTNIedmo=;
	b=Q1wA5NS3R9aVg0Xco0ipACHVS+rdcMFrjMxhU7ocXLBpydFMiWvuplQSul23IFQPm8TNUy
	0OAelf442reoVMKCDarhyeNHu/vnSb8P/tDSMBu7YMRDtDyzKMcifL4UsTBFWpHKZ1J58T
	Yq3wvNFygaHDEWPWbgrQJph8MJI61/M=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-589-1JSJ3_4vMsen8jD9nSRFgw-1; Thu,
 24 Dec 2026 20:21:50 +0000
X-MC-Unique: 1JSJ3_4vMsen8jD9nSRFgw-1
X-Mimecast-MFC-AGG-ID: 1JSJ3_4vMsen8jD9nSRFgw_1798143709
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4F3B6180048E;
	Thu, 24 Dec 2026 20:21:49 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C642C1956088;
	Thu, 24 Dec 2026 20:21:45 +0000 (UTC)
From: Ming-Hung Tsai <mtsai@redhat.com>
To: dm-devel@lists.linux.dev
Cc: Mikulas Patocka <mpatocka@redhat.com>,
	Ben Marzinski <bmarzins@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Nikos Tsironis <ntsironis@arrikto.com>,
	Ming-Hung Tsai <mtsai@redhat.com>,
	syzbot+3de65d76e09d6917dd63@syzkaller.appspotmail.com
Subject: [PATCH] dm-clone: fix KMSAN uninit-value read of region_map
Date: Fri, 25 Dec 2026 04:21:35 +0800
Message-ID: <20261224202135.447395-1-mtsai@redhat.com>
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
X-Mimecast-MFC-PROC-ID: giM1-dIoTjWXDx8rpMphtFp_QHKBTEaTq-dZbyLJ7JY_1798143709
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

dm_clone_metadata_open() allocates region_map with kvmalloc() and
loads it with __assign_bit(). On x86 KMSAN does not track those
inline-assembly bit operations; it therefore reports an uninit-value
in _find_first_zero_bit() and _find_next_zero_bit(). The loading loop
also leaves the trailing padding bits unwritten when nr_regions is not
a multiple of BITS_PER_LONG.

Fix by allocating region_map with kvzalloc(), as the dirty-map
bitmaps already do.

Fixes: 7431b7835f55 ("dm: add clone target")
Reported-by: syzbot+3de65d76e09d6917dd63@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3de65d76e09d6917dd63
Signed-off-by: Ming-Hung Tsai <mtsai@redhat.com>
---
 drivers/md/dm-clone-metadata.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/md/dm-clone-metadata.c b/drivers/md/dm-clone-metadata.c
index 75ea39d18c12..011b9c4cc960 100644
--- a/drivers/md/dm-clone-metadata.c
+++ b/drivers/md/dm-clone-metadata.c
@@ -568,7 +568,7 @@ struct dm_clone_metadata *dm_clone_metadata_open(struct block_device *bdev,
 	cmd->fail_io = false;
 	cmd->hydration_done = false;
 
-	cmd->region_map = kvmalloc(bitmap_size(cmd->nr_regions), GFP_KERNEL);
+	cmd->region_map = kvzalloc(bitmap_size(cmd->nr_regions), GFP_KERNEL);
 	if (!cmd->region_map) {
 		DMERR("Failed to allocate memory for region bitmap");
 		r = -ENOMEM;
-- 
2.49.0

