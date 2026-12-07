Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652976;
	b=IOOyMEWG4vKbGvTiOPxJPhzZm0jly3RM9NcV3cp0nXKkDb5FZw7/pa6+jQoZAT5kHUjx
	 49OdYttZhVBVXok27ShgrP/OMfdJOnGpZ1tHHUbrCVeNaXm3hF2MHEwNnN1ZyTsGmmHtY
	 5yDmzaHqoGOl1gewZfqhOnnSNfbHcuOEnhE8JabIcwrWCVIPUnNPxjWoaFtox+9NoqMqz
	 P9tm80qhdUbZuFLCCx6YtLHTaaFzN/yfNWqoYw8SlPzjWpJIZSNRC56srsVLq0tTxoDIL
	 nQkOfRM1E6fXltpTxW0q7r/n4SWV48E1wJlgjOELYVOO9A0to/R9nqDF2MPq5fBCMaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=mdup+8R6lEoDrupjOtUDR+m6NE7/qqlyx3xV0M1DI3g=;
	b=BUcnEfmgViEYHZZVSlrSzNPlD08qgqYkxLLighJbAM0j8jOWuvs1nYTKMNKsI0pfISAS
	 XXeoSvYt1lj4zvq+CsiVCXrXcAyOM+xgfme13FHvE0kl/Wcel2SSCAnmaWhUTtiHg0O0z
	 ka3vj2knR3ODTPuQKUSNSUCQE8JBigeXRKHWVGBue8ykXkgJI2IDrKziEkvMfu5MycXwU
	 eo6CluxDzpkBrJMOFMBjXyL+89nUkLDnv9s3lV0Rh/HkzB6uo3hnR9VQoZRS/4YfF5Yx4
	 bXwfSZJ4RH8O9lF4FwrVIYE1q+K/JKmx6PLASukZ1q8kPF2t/a436x3toc4R5yhvh7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bvZ1/PCC";
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C39C6606A332
	for <dm-devel@lists.linux.dev>; Mon,  7 Dec 2026 14:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C39C6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvZ1/PCC
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ccca948203aso1647968a12.3
        for <dm-devel@lists.linux.dev>; Mon, 07 Dec 2026 06:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652975; x=1797257775; darn=lists.linux.dev;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mdup+8R6lEoDrupjOtUDR+m6NE7/qqlyx3xV0M1DI3g=;
        b=bvZ1/PCC06Z3HBpPuBbaht3TzFwjDLDgS2XxLPhP1A+hyP9TTzShFHQPEmYSLAOjgn
         7/whu4+8ajWe5rUM26GUe+4baOCIfq5T0mRemqpLaKALXudEgPmpVrLtdOm9B1AeU+Y3
         LgiWEVv9pVx1/Cfh9/K5LQmafMzeEmXPligZucmDjJaLuIgGTVeG5v+p+qi92TDOiMjT
         Bb1+X8q8IoZzmVDakbj8t1zTbZumQjoP3neoEbeGryxwJU4yRynVul3L8L9+/y0YDxlV
         +GmMg4r6coVC5feSb1veGwyV/r4Gc6uTsIdsGwnYLAE4dMu8zK/ZE+UyTUzkMVE2z7Bl
         MwCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652975; x=1797257775;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mdup+8R6lEoDrupjOtUDR+m6NE7/qqlyx3xV0M1DI3g=;
        b=UKIYw9+ugQEjog07IAf+JetgX6UkJXyZL+ilqYIFyT+u3nfSlnV4n8Fm4T97QYVRSJ
         +P+zhBxHjlNTMghnPQ1Qxed8402Z32W1udqmnkq253LwxVVoXhsoqBqQBxgbBrCEnelT
         zVfxoYSa3zGUxRG7pmzQdDJCMpOXbNNj90ibmmNUpC7v9jN4Lanp5phFqT9tAlxrqBPA
         TOlxTNUsbB6UbqSecXed46IFr6QBjbWKNHbITHmBGdUBcxRriHw7rwMsWX0gQ4wFWBVY
         7lLXrcMxoZr9x5mQtKWS37gSenYKG3msWCWQG/SqlLcEtoW3jBx7NdFHrQpvGTNWMC/e
         WT6g==
X-Gm-Message-State: APuU4Z+gaLFh7bxn/GO1eSLmh5+DabuRKNCTKscWbNtvbaf3aEkiwRsh
	aMSk/wQY14BT5J7aBCI3azcSIXQuv5xT4HuZJ2Aox5BLVD4R7pjDwqam
X-Gm-Gg: AZFdTZfmcB6dpXQ5le3lS62LiwD1icCnb5KEeGcLlOCVoSJSv23Fmywp4RHGODpXelU
	pL+oqNO6aWJ/gXPYFi7rzbEGi1jhm/U1isvR/O76Pmqn8VPQ/RI4Fk5KTKqTaIj4V0QF6hSX5zo
	44Ry9z6HP2cAHqi99KPjsGICHnN7u0QzPusJhAmc5W8liPXdiuxcXNzxTE/tnZELkvUJby1PEwa
	Jdz+re9gbaDGcv/FV9hFCCFeI/3JNtkObeBtolF5AYY0Z9Ije2QPHSU8ea5D7vV8lDCZcG4CPLe
	kvifWDguHgqhAgZAOvDLGhHQ5BwxAFq93VNzQ+y2RpuQTIq9m9uXXvBFctylrX1fCM+HzcZTc49
	om7lGwzj2EgaszoKrk/q61lKQ4mW188UsmfpwJzXah7OBu9B/SKNEwmzrqVZbWq/OFhYVxwfvYE
	w7ppIEh1Ncpf96hGaPEFhfO7JA+4DENcpmbvBiEWvBGUfuQiBpS0pl7UqfMIC7JMFqNNzKzJXLZ
	IDeR1CsSwLrtFoXNBA6YMh+ROKXx9R/j4SuR9a1j303rC/isk+ecNK2tABu/1YLpxp7J8hJjcyW
	wjIhe69CwOYgEHLxmu6EQQb+HJDifwFYNIyjWB/W
X-Received: by 2002:a05:6a21:a8d:b0:3e2:b17e:40e6 with SMTP id adf61e73a8af0-4155ef15739mr11257090637.4.1796652974833;
        Mon, 07 Dec 2026 06:16:14 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235c40e5sm4977587a12.16.2026.12.07.06.16.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:16:14 -0800 (PST)
Subject: [PATCH] dm thin: Add a presuspend_undo hook for noflush suspend
From: Alex Guo <alexguo1023@gmail.com>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
 Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 14:15:42 +0000
Message-ID: <179665294268.1166597.16688573948862661343@gmail.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list

thin_presuspend() starts a noflush suspend by setting tc->requeue_mode
through do_noflush_start(). The only code that clears it is
thin_postsuspend(), which runs only when the whole suspend succeeds. If
__dm_suspend() fails after presuspend, for example when the wait is
interrupted by a signal, the core calls only
dm_table_presuspend_undo_targets() and skips postsuspend. The thin target
has no presuspend_undo hook, so requeue_mode stays set.

The device is then still live, but thin_bio_map() completes every bio with
BLK_STS_DM_REQUEUE. DMF_NOFLUSH_SUSPENDING is already cleared by then, so
the core turns the requeue into an I/O error or keeps requeueing it,
until a later noflush suspend completes.

Add a presuspend_undo hook that runs do_noflush_stop(), as the thin-pool
target in the same file does for its own presuspend state. The hook must
not test dm_noflush_suspending() because dm_queue_flush() has cleared the
flag before the undo hooks run, and requeue_mode is only ever set by the
noflush start, so clearing it unconditionally is safe.

Fixes: 738211f70a1d ("dm thin: fix noflush suspend IO queueing")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Similar fixes:
	d67ee213fa57 dm: add presuspend_undo hook to target_type
	pool_presuspend_undo() in the same file (dm-thin.c:3652)
	raid_presuspend_undo() in dm-raid.c

 drivers/md/dm-thin.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/md/dm-thin.c b/drivers/md/dm-thin.c
index 358ed77ffb2b..4d0f250611e5 100644
--- a/drivers/md/dm-thin.c
+++ b/drivers/md/dm-thin.c
@@ -4374,6 +4374,17 @@ static void thin_presuspend(struct dm_target *ti)
 		noflush_work(tc, do_noflush_start);
 }
 
+static void thin_presuspend_undo(struct dm_target *ti)
+{
+	struct thin_c *tc = ti->private;
+
+	/*
+	 * DMF_NOFLUSH_SUSPENDING is already cleared when this is called,
+	 * so don't test dm_noflush_suspending() here.
+	 */
+	noflush_work(tc, do_noflush_stop);
+}
+
 static void thin_postsuspend(struct dm_target *ti)
 {
 	struct thin_c *tc = ti->private;
@@ -4498,6 +4509,7 @@ static struct target_type thin_target = {
 	.end_io = thin_endio,
 	.preresume = thin_preresume,
 	.presuspend = thin_presuspend,
+	.presuspend_undo = thin_presuspend_undo,
 	.postsuspend = thin_postsuspend,
 	.status = thin_status,
 	.iterate_devices = thin_iterate_devices,
-- 
2.43.0

