Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847632;
	b=T+8GOSRhv4oLVxK830w2TDvgZw6/6FWDmH0HUN9MwYa/YvnxC9ammhuI4/qnwvpjYRRS
	 /jZS++0XSlKiXjzzc0ZYgb5+I5E0i8xTPL+rdFNzB8uG1lFh2mRL+gWI2x3Br30y3yw1L
	 WCVx7386/JjhO0ysvA853s0EcqMkv7XGxcxanIVXWK8TJLRG8RzMg3ehNNNU0cZChB151
	 it++LnSObVy50Voe4dEjWvrM9fq+QQYQlro99XLJz/FQmzdVwHx4mmFL294v5ntbmEZfB
	 WkN88B9ye6CHz4XYjaWTVlkzWxplAf6yepnPNHKP5U95jRs5Id4dxiCkircNUcGSv6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=vwU8wE5ns9DTciCijv8F2NrwDQFp22dr0x1AnMVGZRk=;
	b=kSJ3zW7fgz7oQU4AMqfAPW0p2oVNw5mVzdCyHNWXkKcSwX/DtxuQyHuc5liU+zJNhFP8
	 b6dM/z8b0Rp3vEIqFo924zmOWxyDo0EAF1uVRSDMPbIvticEmdYO/bM+lFpDKhctafNDY
	 ZNeqASuW9Twquzg/09e7/1bj6rvKNm7O5PJEG80InyvBhFderaGB01e1SJCOvT/RfLBdN
	 rwzv7u5UfP6AX8ZbsTKYFAsUAvoM8amkc9ogUj4+lQ3rvxnV2l5HYBIsGT6/b72ffG0js
	 +oveR6f8dgdI3PPb7tYQCTpeXytyT1rc30LgcJG03EGb3OUHeU1Fi+kt8PBEYYh95DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="O9/Ufk/e";
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE191606A31A
	for <dm-devel@lists.linux.dev>; Mon, 21 Dec 2026 10:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE191606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O9/Ufk/e
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4db3db8687fso6131982b6e.0
        for <dm-devel@lists.linux.dev>; Mon, 21 Dec 2026 02:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797847630; x=1798452430; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vwU8wE5ns9DTciCijv8F2NrwDQFp22dr0x1AnMVGZRk=;
        b=O9/Ufk/e2aHbn5J76PNpDwWGHJJAL5AhgSwlqT8cJHjDaUHlvaSg1J567iYDXZfICN
         TWSPcpFMmDYLZCTqpRVzr0fGwcM4SLEhygcGKNzVRVzb740/7fYGXAH7DJ/uDCraPIak
         3Aqb/dR7gCtEzIdHJeA1j0FEcrx8eD6CArDx1Pdtc2wcSP1oDmbfhC9z0V9zRXanE0cS
         jBOTvamPoSGLMFGLIYSRpnlaYk8arYWdUvDIcUoG4NIP8gxYfZCkbpnnc/0q+OFBRJB8
         /9qCheJzCD62tHgEKKEU5gFJk/ldXRAGIZ6xJtFNVWjoiNjFaXQEJxe7Rwt7zoNd9ZLG
         4wkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847630; x=1798452430;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vwU8wE5ns9DTciCijv8F2NrwDQFp22dr0x1AnMVGZRk=;
        b=gSTPoeWhzo+dlnJhIePwvTMuY8qWvWyYDzfmWQcKDvSkC/9+fxgezbw1j5waewqKdw
         6eDwOQ2OxoKRe+XQVVMTQLSB1qalZylzniuQvBDeNgwAnr904B/dcIYwue69lGiJ88qf
         ApFYRGYAt4l17ECfESyD14XWMClZ4vsPiYGINIe8h9UD/l4M5QcZbYWNaOgTs3c52Bfi
         Dyh79NbZus5YBw2M09Y2nFkSQEMSlxie61Y4vZMe9qkv7wSR/eMpmffnyBZANmHad3bU
         cQJOoXLUHNnaS3x9YLSUmnPSZChgynAa/N3lVBSL4ABY1vrPzNMDUTg/dK60T3ORXbDK
         Pp6Q==
X-Gm-Message-State: AB4q+uF8Udfqkse105q4qWkJtlmaFVvrAwDP0FH6EGBO1ez/L+t0NvVG
	oY5vClgz8Vy3vTkuxUkHSy+xPjFcYcE+JXYg3eiiWGmNFX+85jkI33xQcXnh1wNcqBFTKxlT/gy
	GmZ32CSkOMk2JdUNQM93d/v0DcAjIX25LpeDpPm1pSbWcne6s2driTFsliBjdZcp35NUfRWX5nv
	+RGJv5V6ZJjmJ+RAa4PZ1n6VVd6ErORT15O7mF5kPLo2NBdrDwj4+5Q4Bm81VQrXs01C3w1Zo=
X-Received: from iobp7-n2.prod.google.com ([2002:a05:6602:8687:20b0:9ea:223a:6eb3])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:6415:b0:582:5f48:849e with SMTP id 5614622812f47-5856dd556e8mr5196635b6e.53.1797847630316;
 Mon, 21 Dec 2026 02:07:10 -0800 (PST)
Date: Mon, 21 Dec 2026 10:07:09 +0000
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221100709.2135243-1-zhenwenliang@google.com>
Subject: [PATCH] dm zoned: cancel the flush work on the constructor error path
From: Zhenwen Liang <zhenwenliang@google.com>
To: dm-devel@lists.linux.dev
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski <bmarzins@redhat.com>
Content-Type: text/plain; charset="UTF-8"

dmz_ctr() arms flush_work with mod_delayed_work() before initialising
the reclaim of each device. If a reclaim initialisation fails, the error
path destroys flush_wq and frees dmz with the delayed work still pending,
and it does not tear down the reclaims already set up for the previous
devices.

Cancel flush_work and destroy the earlier reclaims before the rest of
the cleanup, as dmz_dtr() does.

Reproduced with failslab on the allocation in dmz_ctr_reclaim() while
starting a dm-zoned target on a zoned null_blk device: "ODEBUG: free
active object ... timer_list hint: dmz_flush_work" from the kfree() in
dmz_ctr(). With this patch the same injected failure is clean.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: 3b1a94c88b79 ("dm zoned: drive-managed zoned block device target")
Fixes: f97809aec589 ("dm zoned: per-device reclaim")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 drivers/md/dm-zoned-target.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/md/dm-zoned-target.c b/drivers/md/dm-zoned-target.c
--- a/drivers/md/dm-zoned-target.c
+++ b/drivers/md/dm-zoned-target.c
@@ -938,6 +938,9 @@
 
 	return 0;
 err_fwq:
+	while (i--)
+		dmz_dtr_reclaim(dmz->dev[i].reclaim);
+	cancel_delayed_work_sync(&dmz->flush_work);
 	destroy_workqueue(dmz->flush_wq);
 err_cwq:
 	destroy_workqueue(dmz->chunk_wq);
