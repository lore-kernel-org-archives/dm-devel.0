Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814176;
	b=bNePNGhiIC03zDc1aOoKwWUuhx+UhWhUlFoVy6+lRK5MYF2c4sDLQ3mFPPz4ffaJe5Xp
	 vUkV5mIK5mhXdZO7kaQnW5up7Io/tGVfYe8WIaet53GWCaOWDkHqEXtzvb6OvNnrC90dh
	 593+9tkcTF0fxt9BUzCClPBVNtnlgJrRDHpQaFkCe4XB63Cnv/FItJ3jMF2E8jQofBS9h
	 QmVSqcW6NYPOvFhe9OLmbmtU1IGG//f/0bWlXn1N7gUMVgnxV1uv1u29nJLNXzqssZNrF
	 mCuOhQPrhkab9e5Iz2eOoadlo4KyiO00ubiAqDhSE1x8D6fxdydRK16h4QQUVxn/VfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=zT14WVxnf3RuA9NQKvJ+faOA/ptjgZgDWBR0qNCXbHE=;
	b=g0OfUitgm3iRqDvZxC5C72zBHPmer+RKqya3RCY4BT96Uz6OzvvFGk8lN1DVSQBMO8xK
	 ySNAU2kXa/WvUov4dBQFM+I3ZYSKzw6UlCPltsFZYnFUZeUDuqduM54VhysbRsAPO8kBD
	 App0MtwGCZ6TraLK/B+9sThZoEZwULy3d+ohbTiQcgUZz2J/1/CDdZRKmazycFkAu3HiV
	 rg39eZ6CkSxxyUkYoG5f1F3fE6vC/uSTd/rXWcG7Xo80XxBdoi430saSFKORIFRxJdfdv
	 mxHOu8CAb09VqelYBGvi3QUCH8KH6i6wrcosHaiPxP354gHVi0bvZVMrZL7NEwbjZIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b+MF1/76";
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5BD606A32D
	for <dm-devel@lists.linux.dev>; Wed,  9 Dec 2026 11:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D5BD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b+MF1/76
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f046b0adc0so5807535ad.1
        for <dm-devel@lists.linux.dev>; Wed, 09 Dec 2026 03:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814175; x=1797418975; darn=lists.linux.dev;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zT14WVxnf3RuA9NQKvJ+faOA/ptjgZgDWBR0qNCXbHE=;
        b=b+MF1/76joKF4EZyqolS3s1DwHsJc4LExggFe7YOkGi5PVSBnfmNftWWXWWDiXnLc5
         rnUQRcnZa2mImBIlVgiiu07Bs2XZrFytFdiSV2CagrhWnbeFyIy+4JSKe+HhwJeAf72P
         /fyNXugqNR5Xj9EFwNQWhTVqNsgpcDtQTdNA68zd/oqXifDz2ITmBkQDlDymUAy2YOVV
         hcZUzdIOtOZrd0UMAUWjHASLDhu/kQTOPS8zIv+ERKb94xSHBKgCqZYKPzy8ukQSzdLL
         CXqQ+Uyr0b+ea4lPUMnb/lK2+TuLdpDlBvLlHWy0BwHBOi5QeGDt5WbLHhPE3CYyMOp4
         DLYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814175; x=1797418975;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zT14WVxnf3RuA9NQKvJ+faOA/ptjgZgDWBR0qNCXbHE=;
        b=v/qUcEirvOSCl1yDBzcRM7ae2pQsjQZMS0NABwWu03SADzYS01ftYkrJCZYe+5A55G
         ROQNqMESuTJErh3mzjfBvvD7QlGwS0Vlvnm/DjcQWxr9JWgtxQ4UCLiX3Lo/payUvURC
         qeWPpmIIOiDcE9zSojhLPDAcylt5XasflHK4AX+MGS5efQYY2Gl3zfNuxYNP7u8SexLJ
         uTXclIQeTQxpAUez+Dm2ItuPaC8WxxChCvhksnkdDKPb/GqwUxme1PaBCeRjRzakKEoy
         8NqLQO0Yt+jfnQjBl3l8mUy3OdMVoOXl9+TIDYj8h0NcZOBIGXySoWN2Dn3zH5U0NTM5
         biww==
X-Gm-Message-State: AB4q+uHTxX6aVhAEXglUO8CePsyVwPz8Oa4x/hyb6nS7wLkBANkbk8K1
	RkDzDry6ErESsna6eVAbysqMcCEAsiwrNK8jITqMA8U9/HnI+xIedjOp
X-Gm-Gg: AZFdTZdLeiKSezsFWBsf1oor06jNjtf9Zxq+XFMfYFfuS/fDlmdLtY9sWowuOtGSwgJ
	PLjMNoaMnP9S4889H2wj20ohoUoYexwlwn4MB6xtCWJFmIzvqQhK+UJC95xq8MyjkQyUjbGIzst
	9JTnex0ixRWcI7CaOAFMzZ7MKRYOW43AJ3xGp8LLWPU8w3h9qjWmCnY01/DXqJuL1sJZtWBHXbw
	6c81clZqc8q6Vfq1OOPeLkC+jbNcdak2GzLm1Gmo0OAMJCKoN/m+qZ3zEI3wpukdeaHCJqe3sy1
	1+Z81w33rebU+Zhi0x/7cnpb0cG5N5nT0lwB2eh2hRtTsCWGoq6HduLrYMDezq+eOubW8nh1sI4
	i0M8j4uGHKPVg6uoQYDRatxucGuTirshqMHuUC+7tWbAvZg9EI0hVYAysbyIGIjOt4dXfmT8gpn
	HX2lg6mRhoF2zHSg4VLQUr/Q+e8e4+b59wUg8EnpuLPM3fSEGN61f7Chpa0aJJaYw1d9iNVRdqb
	u59x9henbrRqLxIE909IArJedhhu3wGGknXkZ0jrtTRQm4NJNpaqZQ9GZknVvE8RuliDZbEHSME
	10GQd0gntadQDPD2vWdWdCHGlK4JTVKkUbQlJq4e
X-Received: by 2002:a17:903:22c2:b0:2e5:a355:56e4 with SMTP id d9443c01a7336-2f42c3f6afdmr23252155ad.11.1796814175391;
        Wed, 09 Dec 2026 03:02:55 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3ddc8fsm14470815ad.48.2026.12.09.03.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:02:54 -0800 (PST)
Subject: [PATCH v2] dm thin: Clear requeue mode when a noflush suspend is
 aborted
From: Alex Guo <alexguo1023@gmail.com>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
 Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 11:02:49 +0000
Message-ID: <179681416908.1708632.2074102990169050815@gmail.com>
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
interrupted by a signal, the core calls dm_table_presuspend_undo_targets()
and skips postsuspend. The thin target has no presuspend_undo hook, so
requeue_mode stays set.

The device is then live again, but thin_bio_map() completes every bio
with BLK_STS_DM_REQUEUE. DMF_NOFLUSH_SUSPENDING is already cleared by
then, so dm_handle_requeue() turns these bios into I/O errors, starting
with the bios that were pushed back during the aborted suspend, until a
later noflush suspend completes.

Add a presuspend_undo hook that stops the requeue mode, under the same
dm_noflush_suspending() test as thin_presuspend() and thin_postsuspend().

For this to work, __dm_suspend() must undo presuspend before it lets I/O
through again: today it calls dm_queue_flush() first, which clears
DMF_NOFLUSH_SUSPENDING and replays the pushed-back bios while the
targets are still in their presuspend state. Call
dm_table_presuspend_undo_targets() before dm_queue_flush(), in the same
order as __dm_resume(), which resumes the targets before it flushes the
queue. The existing presuspend_undo hooks (thin-pool and dm-raid) only
clear flags and resume the pool's thin devices, so they do not depend on
I/O being unblocked.

Fixes: 738211f70a1d ("dm thin: fix noflush suspend IO queueing")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Call dm_table_presuspend_undo_targets() before dm_queue_flush() in
      __dm_suspend(). With v1 the hook ran after the pushed-back bios were
      replayed, so those bios still failed with -EIO (pointed out by the
      Sashiko review of v1).
    - Only stop the requeue mode for a noflush suspend, so an aborted normal
      suspend no longer waits on the pool workqueue.
    - v1: https://lore.kernel.org/r/179665294268.1166597.16688573948862661343@gmail.com

 drivers/md/dm-thin.c | 9 +++++++++
 drivers/md/dm.c      | 9 ++++++++-
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm-thin.c b/drivers/md/dm-thin.c
index 358ed77ffb2b..6fb4baf0c441 100644
--- a/drivers/md/dm-thin.c
+++ b/drivers/md/dm-thin.c
@@ -4374,6 +4374,14 @@ static void thin_presuspend(struct dm_target *ti)
 		noflush_work(tc, do_noflush_start);
 }
 
+static void thin_presuspend_undo(struct dm_target *ti)
+{
+	struct thin_c *tc = ti->private;
+
+	if (dm_noflush_suspending(ti))
+		noflush_work(tc, do_noflush_stop);
+}
+
 static void thin_postsuspend(struct dm_target *ti)
 {
 	struct thin_c *tc = ti->private;
@@ -4498,6 +4506,7 @@ static struct target_type thin_target = {
 	.end_io = thin_endio,
 	.preresume = thin_preresume,
 	.presuspend = thin_presuspend,
+	.presuspend_undo = thin_presuspend_undo,
 	.postsuspend = thin_postsuspend,
 	.status = thin_status,
 	.iterate_devices = thin_iterate_devices,
diff --git a/drivers/md/dm.c b/drivers/md/dm.c
index 1881d86111fb..86cbbbf2e064 100644
--- a/drivers/md/dm.c
+++ b/drivers/md/dm.c
@@ -3041,13 +3041,20 @@ static int __dm_suspend(struct mapped_device *md, struct dm_table *map,
 
 	/* were we interrupted ? */
 	if (r < 0) {
+		/*
+		 * Undo presuspend before I/O is let through again, as
+		 * __dm_resume() resumes the targets before dm_queue_flush():
+		 * targets still see DMF_NOFLUSH_SUSPENDING, and no bio reaches
+		 * a target that is still set up for the suspend.
+		 */
+		dm_table_presuspend_undo_targets(map);
+
 		dm_queue_flush(md);
 
 		if (test_and_clear_bit(DMF_QUEUE_STOPPED, &md->flags))
 			dm_start_queue(md->queue);
 
 		unlock_fs(md);
-		dm_table_presuspend_undo_targets(map);
 		/* pushback list is already flushed, so skip flush */
 	}
 
-- 
2.43.0

