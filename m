Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415486;
	b=ecg68ouv+4MnqANpztZ/Gq18B0mq1zCh1rphiaqLNzTeazxjZIvwFCwMhXppWCh6LDm1
	 cwlGSui3xq8YQbgV+6SFBcdCb1WRewg3leH76EnKYaizCPaCcqOw6+o2wbzRo1TePRs6c
	 oEViIoaoYYv3Srmmwkc7YYyJeEKSSRtSh+YGTFOxEnzgefn0Pcwg3fLv3VxS6HsT23ezW
	 lsPuLFyuIARcnWmwFuPpo0fv8fcN7gNVIc2saXjbYpLXBBHVsWQLDupEGMXIAAv3XRCb8
	 u/H+pauw6srv0ulgHe5w5i3VXkrKBl2qePff44giBqG6zPCjxFVD0GYhb6zQlZD1omw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415486;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fUO2wcGm58Ll2mk6ODc3V5xuzyhezhT/Q6uqXRTw8i8=;
	b=fObrdL667N06zzvGZbLsv7YtFRFGB4RmKIiZE63nUDDXRKPR+sY084v8zwmovKYx6+f5
	 o63FlutKoUdvM9S+bHRpuw8MUNp8X5doFK6ZL7XmCXVa70D18jn0KsAPkKt+XvPW219x/
	 +z/fYlBYfSRacPyWYElZbnLf7G05R7873/41tw+6NWhAMpQMh/QXLC9SEWyZYihqKMNbm
	 kNyw2mJFu5jHb1VaCmdW8W8O/FYKN5a4SNanWArojie0QcOdxEtgTQTsbJ/s804B8+AP6
	 aupL/AvKfSiwlDWt/MtunFRweNyl8yEf3wx9uh1t3OgMq4pU+ATYL/poOQvnCJWq33w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="VAnQZG/z";
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2B1606A322
	for <dm-devel@lists.linux.dev>; Wed, 16 Dec 2026 10:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A2B1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=VAnQZG/z
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797415482; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=fUO2wcGm58Ll2mk6ODc3V5xuzyhezhT/Q6uqXRTw8i8=;
	b=VAnQZG/zR3wgElrj+VYoCtCA/J3IIxjaPCc+edcPaVveDimUGhofBurZe48Zd7bSuaJUs3JKEzmOKWiHJz8sijEQHuA7KyZHdI3ByRX6vDLxYOTA6CBf4uAJpwLnPfwiSQA0p6oeVX5jJ+5LjoPdVRAGqeX+/YeXVgPTCW4gAwE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=18;SR=0;TI=SMTPD_---0XHXz2K5_1797415481;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHXz2K5_1797415481 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 18:04:41 +0800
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
Subject: [PATCH 6.6.y v2 10/19] md: add a new helper reshape_interrupted()
Date: Wed, 16 Dec 2026 18:04:25 +0800
Message-Id: <5698280221c2732e42ab304aa70e01abc8e22c7d.1797408898.git.yunye.zhao@linux.alibaba.com>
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

[ Upstream commit 503f9d43790fdd0c6e6ae2f4dd3f70b146ac4159 ]

The helper will be used for dm-raid456 later to detect the case that
reshape can't make progress.

Cc: stable@vger.kernel.org # v6.7+
Signed-off-by: Yu Kuai <yukuai3@huawei.com>
Signed-off-by: Xiao Ni <xni@redhat.com>
Acked-by: Mike Snitzer <snitzer@kernel.org>
Signed-off-by: Song Liu <song@kernel.org>
Link: https://lore.kernel.org/r/20240305072306.2562024-5-yukuai1@huaweicloud.com

[yunye: placed reshape_interrupted() after is_md_suspended() in the 6.6
 md.h layout.]
Signed-off-by: Yunye Zhao <yunye.zhao@linux.alibaba.com>
---
 drivers/md/md.h | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/md/md.h b/drivers/md/md.h
index 0ce09171e4c3..a5a939505e90 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -588,6 +588,25 @@ static inline bool is_md_suspended(struct mddev *mddev)
 	return percpu_ref_is_dying(&mddev->active_io);
 }
 
+static inline bool reshape_interrupted(struct mddev *mddev)
+{
+	/* reshape never start */
+	if (mddev->reshape_position == MaxSector)
+		return false;
+
+	/* interrupted */
+	if (!test_bit(MD_RECOVERY_RUNNING, &mddev->recovery))
+		return true;
+
+	/* running reshape will be interrupted soon. */
+	if (test_bit(MD_RECOVERY_WAIT, &mddev->recovery) ||
+	    test_bit(MD_RECOVERY_INTR, &mddev->recovery) ||
+	    test_bit(MD_RECOVERY_FROZEN, &mddev->recovery))
+		return true;
+
+	return false;
+}
+
 static inline int __must_check mddev_lock(struct mddev *mddev)
 {
 	return mutex_lock_interruptible(&mddev->reconfig_mutex);
-- 
2.19.1.6.gb485710b

