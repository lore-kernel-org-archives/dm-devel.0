Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415488;
	b=JmWUY/xI1HXo5mk8MFpRQURZHZcMBCXQamgKKnezXfIsjKudZNRxIkVuLqK/wgZUrjP8
	 bL3qaVb5IxEnc4PQm/1osiYgkKJPDIB0oQ+iKNlrms0iROELAf22WN5NMBqF9xKuvltYb
	 9QPh7UdS5y2IH5Y3RIevFaCq07k6OAIAaPiPQ53OlnrE8h88As1HxUGv6vxQSvZ8sjjoE
	 OGGfYPp8lWexlzh11awT2WBHOdei0LB7nGPoFAQY258Qy2wWBeEKPuE10E6A+7EgijWmo
	 T7a8nPepcKXr00nTCKaWARasiK1+vvgtqQmZI/Mi66Fou819/fXgrAd/J8aYnuO9YWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415488;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o7Kn2J5Idhz+XndGFiDGz/ZvSQKUdUXLWFMwe048aFA=;
	b=Qzk+8jfbHyxan2/KfVbsdcmfYOc4OhJXV83+5CuMaBSN3b+r0RuBFOBj2UHNbZ8evv0j
	 XT1Z0u5Oe/NimP1FJD0YZI07zYk3DYexuIYT2LIx4OTL7X5wsBC7PAa6a8SgZv2eJmF5N
	 a8iIuMFSOBUCV2FuOo2k9s0+XInY4TTo99Xfnq0/1b+ibE9qF76EboazloO4tSFUKgf+T
	 8CrCE8uLrY9YTVEhVcboYQUU7ZzK3DSC5vh6/vi8n7WmJBoZDOeWVBEi3uuOb5cQnG8/j
	 0yuny1HczzX0/Dk0GQ/D9c4Yn0URwRlULYFefov18ZRUdDFHC1Yi3F00llYIEhOc84A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="sm/iCcII";
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA857606A6BF
	for <dm-devel@lists.linux.dev>; Wed, 16 Dec 2026 10:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA857606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=sm/iCcII
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797415484; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=o7Kn2J5Idhz+XndGFiDGz/ZvSQKUdUXLWFMwe048aFA=;
	b=sm/iCcIIXwpD4tXF7WgZCrO/FJBsfhy5QUpd17rn9WGN2iC+nEKvKplVaj+s/JF6HRWGtyd5GRT0qySJuovNYOS966Y72vNXkuAbp7Za+nCS81z13QBokfRRtWOAKnHZV7UEXIO0rNW4Wb018u2pY3zN5U6dgu6VVhAUiI8NSx4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=18;SR=0;TI=SMTPD_---0XHXz2Kp_1797415483;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHXz2Kp_1797415483 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 18:04:43 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: stable@vger.kernel.org,
	linux-raid@vger.kernel.org
Cc: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Yu Kuai <yukuai@fnnas.com>,
	Xiao Ni <xiao@kernel.org>,
	Li Nan <magiclinan@didiglobal.com>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Alasdair Kergon <agk@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	joseph.qi@linux.alibaba.com,
	Sasha Levin <sashal@kernel.org>,
	Greg KH <gregkh@linuxfoundation.org>,
	yunye.zhao@linux.alibaba.com,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yu Kuai <yukuai3@huawei.com>
Subject: [PATCH 6.6.y v2 13/19] dm-raid: add a new helper prepare_suspend() in md_personality
Date: Wed, 16 Dec 2026 18:04:28 +0800
Message-Id: <1a31a395d1cda6c58f3783645899cd40db2c3b6d.1797408898.git.yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
References: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Yu Kuai <yukuai3@huawei.com>

[ Upstream commit 5625ff8b72b0e5c13b0fc1fc1f198155af45f729 ]

There are no functional changes for now, prepare to fix a deadlock for
dm-raid456.

Cc: stable@vger.kernel.org # v6.7+
Signed-off-by: Yu Kuai <yukuai3@huawei.com>
Signed-off-by: Xiao Ni <xni@redhat.com>
Acked-by: Mike Snitzer <snitzer@kernel.org>
Signed-off-by: Song Liu <song@kernel.org>
Link: https://lore.kernel.org/r/20240305072306.2562024-8-yukuai1@huaweicloud.com

[yunye: context only (6.6 raid_io_hints() uses limits->io_opt).]
Signed-off-by: Yunye Zhao <yunye.zhao@linux.alibaba.com>
---
 drivers/md/dm-raid.c | 18 ++++++++++++++++++
 drivers/md/md.h      |  1 +
 2 files changed, 19 insertions(+)

diff --git a/drivers/md/dm-raid.c b/drivers/md/dm-raid.c
index 6b383308bf4c..9ae33c920338 100644
--- a/drivers/md/dm-raid.c
+++ b/drivers/md/dm-raid.c
@@ -3804,6 +3804,23 @@ static void raid_io_hints(struct dm_target *ti, struct queue_limits *limits)
 	limits->io_opt = chunk_size_bytes * mddev_data_stripes(rs);
 }
 
+static void raid_presuspend(struct dm_target *ti)
+{
+	struct raid_set *rs = ti->private;
+	struct mddev *mddev = &rs->md;
+
+	if (!reshape_interrupted(mddev))
+		return;
+
+	/*
+	 * For raid456, if reshape is interrupted, IO across reshape position
+	 * will never make progress, while caller will wait for IO to be done.
+	 * Inform raid456 to handle those IO to prevent deadlock.
+	 */
+	if (mddev->pers && mddev->pers->prepare_suspend)
+		mddev->pers->prepare_suspend(mddev);
+}
+
 static void raid_postsuspend(struct dm_target *ti)
 {
 	struct raid_set *rs = ti->private;
@@ -4093,6 +4110,7 @@ static struct target_type raid_target = {
 	.message = raid_message,
 	.iterate_devices = raid_iterate_devices,
 	.io_hints = raid_io_hints,
+	.presuspend = raid_presuspend,
 	.postsuspend = raid_postsuspend,
 	.preresume = raid_preresume,
 	.resume = raid_resume,
diff --git a/drivers/md/md.h b/drivers/md/md.h
index a5a939505e90..15de8aa07368 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -666,6 +666,7 @@ struct md_personality
 	int (*start_reshape) (struct mddev *mddev);
 	void (*finish_reshape) (struct mddev *mddev);
 	void (*update_reshape_pos) (struct mddev *mddev);
+	void (*prepare_suspend) (struct mddev *mddev);
 	/* quiesce suspends or resumes internal processing.
 	 * 1 - stop new actions and wait for action io to complete
 	 * 0 - return to normal behaviour
-- 
2.19.1.6.gb485710b

