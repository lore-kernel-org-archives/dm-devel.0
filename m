Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797517727;
	b=SYNIkcFyYEyrq1V66mmHdeKS+9XwKvbwYgwkSnodxvEh4zHOiuvPMPrGjp6lZiLiDlYt
	 FikmcYAJNvx2GFk5ma7LxLyf7AKGD8pIeFohXx7OzyTrphzYh/uLuTnhi6NQg5eBCM4p2
	 vc5JmstQEfCK/AZ2XA0aPA/mbd2S7o/qDO1Tmqkg+Ik1eqtWDWDBjVPA9N4au2KGKYZ8r
	 o6OwPPAhYzpAEZnHgfB9mR9kQH3P2ktymUDqNxqvH73LV6WRiDN6q9dPW+Fd2DWvEltIX
	 nV1dFJ3lJsQtGJNjQnj/MyjXYGNDOYb8+7CPrU4eaoUWM2CSF82mXXbk6Qgty8lnl7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517727;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2nzpzKWIlCpm/E7Ozby9VbEpFqKmFRy1NL9aBWutHek=;
	b=uAKxN3diHXHATt3UbRtKcFNZ8W2HMqUxqYqLawq85RL4YGNc62jvh0xZQRjTj6EXNQdD
	 JjPIz2hxo979C2UNifmTBgwCOsX0RnWNXnOov2+5FpwWWwaKye5dQAgR7XB3SLE0D59UG
	 LPaHU7NpWdjK8vXm+jLviBRmo79spWU5KcfyaybLfMNXPtRZb2W+VEvzDAidYdnToBX8z
	 RnznpdG+MIkl/C+MsTwyKUPfZEV1T2yxLhl45RSdBu15HABfhuHo5nHxGwEjo1SPescel
	 OqoqZFvC/MQrwQiXzzysDUUUisw6itHqsIgtghyVxoqieAZF1wj7JyFA0kxyngPxjfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtBNVeeK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595AF606A31D;
	Thu, 17 Dec 2026 14:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtBNVeeK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797517727;
	b=aWnlyqyaThyabJM7o6mnEio9Fah4D7fWJqdXZi30DZoXD/V94ufcd4HudKIq5AXLQwSo
	 hDl6SMHgqt/Jgyd1CeZ50jz8cmsCFqU/moV2nrt9GOpPIAs02PfLYgiuXBFFGCz7BBYyq
	 E+vk2Sj0W5KPuPOoNWsS/K2/k2O/z60e3F2Dw9zWCAQRDpPMwycbcpRct4xx6dQ8SYn1R
	 dQqEq5o3WWgo8e7Rm9Hs34SvNS4lOWustFx2C5LS95tUmPyMBuv/7aprMJc5xJXlwl2+Z
	 h1qwSTD6CZ4zbXdL/mMqS8jNdu+CLpORH/WigiOUFudfbyqxaIui/WgQAXy83+bpuLg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797517727;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2nzpzKWIlCpm/E7Ozby9VbEpFqKmFRy1NL9aBWutHek=;
	b=SpvEb2PjeiUcZzgh3uEqL3xKpG6xFAW6yItxKR+TbxLM1tEmmyzhE29C99Uk6756o9lg
	 mnzIX++fpIWURvngZBcxugLYV+f9kfnI9pwdvgKmtXf0Q33z2WqT/Onqmf34YYvHhxd26
	 uLOx9T0Oq6ucAjHmWxexBOWj3ClH9MrS00+02vTt6lrh7JiHF8x2r3UDkhOXMSraxuZw5
	 /k51A+W6wcKfARAoilcx3lA7aQ05CSSZguS44z2VwZk/ppAAbWU7NV9kLDu7vcr315cmR
	 tfuFZXF8lfXE/XMUVCod5LFDPCGZRU8X2D/z2m8yh3HlaQ5fhzJpNgYt12/eiv8Dneg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7ADBE1F00936;
	Thu, 17 Dec 2026 14:28:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517726;
	bh=2nzpzKWIlCpm/E7Ozby9VbEpFqKmFRy1NL9aBWutHek=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZtBNVeeKYiHC9g0A7ix+mSiOBHXpvOVLFiXyjl6ymnet2cYifGgfz53bO1ABGHPmU
	 SBA4HXm3u/S0Vxz/1LHiXN29xx/qNnqvTbIDvXPExsEA9LTLK8UfijBxsLo2q6ljp0
	 phP2z2TQgww84BvZDrRmYkVDdC0MSZNeiRfYp/xOjImCgwoiS9z/rrdK4XeCybRi+E
	 sCV5E3uiS0nX9/VMaQgMHQ7wzZ0cA8ZgesP0C/Pielh8i7nQQ0hvCsa22KN1bKlFLH
	 HZOFRpIG1vpYELRHl5Ju2cEPwoJeBzAplDZ7nKQZQ7rTzLKuQnTVjnnZSDAS093Y//
	 FMzT+LiZbv3nw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D1D9E54D39;
	Thu, 17 Dec 2026 14:28:45 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 22:28:36 +0800
Subject: [PATCH] dm vdo: fix blkg refcount leak in read_block()
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-patch-fix-dm-vdo-read-block-blkg-leak-v1-1-738168453281@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNQQ6CQAxFr0K6tgkzEY1exbgY2gp1kCEzQEwId
 7fq5idv8d/boEhWKXCtNsiyatE0GrhDBdSHsRNUNgZf+5Pz7oxTmKnHh76RX7hywiyBsR0SRdv
 Y4SAhYhDy1PDl6JoazDVlscuvc7v/uSztU2j+ymHfPwRg3Z2JAAAA
X-Change-ID: 20261217-patch-fix-dm-vdo-read-block-blkg-leak-aec2c5d94150
To: Matthew Sakai <msakai@redhat.com>, Alasdair Kergon <agk@redhat.com>, 
 Mike Snitzer <snitzer@kernel.org>, Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797517725; l=2735;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=+7RCtEL/SM+yYL+SdQcYhGN5jmR1ZBlIEZLcFJvNtBY=;
 b=BtIRsLXF1I8txS84ZazvJLVZwT+XcICsQQEozuHkRuKBfV/0X5fyja+sQFhuAIS/gwP7Ut08y
 CNK669Ux9jvAEF7kanHN0ARfOYxL3Z2YTqWEheb0xo7rg1sGcuxSZeO
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit

From: Pavee Zheng <pavee.zheng@gmail.com>

Pooled data_vio objects preserve vio->bio->bi_bdev across reuse:
send_bio_to_device() sets bi_bdev to the backing device via
bio_set_dev(), bio_endio() clears bi_blkg without clearing bi_bdev, and
launch_bio() only zeroes fields before vio.

When a reused data_vio services a full-block uncompressed read in
read_block(), bio_reset(vio->bio, vio->bio->bi_bdev, opf) sees the
non-NULL bi_bdev and takes a blkcg_gq reference via bio_associate_blkg()
under CONFIG_BLK_CGROUP. The following bio_init_clone() call invokes
bio_init(), which overwrites bio->bi_blkg with NULL without calling
blkg_put(), leaking a blkcg_gq reference on every reused full-block
uncompressed read. Because blkg->refcnt never drops to zero,
blkg_free_workfn() cannot run, pinning the blkcg_gq, its blkcg css, and
the backing request_queue.

Replace bio_reset() with bio_uninit() before bio_init_clone() so any
prior bio state is released without taking a blkcg_gq reference that
bio_init() would overwrite. Freshly allocated bios from vdo_create_bio()
are zero-initialized, and subsequent non-clone reuse via vio_reset_bio()
restores bi_io_vec and bi_max_vecs.

Fixes: 79535a7881c0 ("dm vdo: add data_vio, the request object which services incoming bios")
Cc: stable@vger.kernel.org
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
Note on tooling and verification:
This bug was identified and the patch and commit message were drafted
with assistance from an AI coding assistant, then verified by source
inspection against the block layer and dm-vdo code.

Compile-tested on arm64 (Debian GCC 12.2.0) using defconfig with
CONFIG_MD=y, CONFIG_BLK_DEV_DM=y, CONFIG_DM_VDO=m, and
CONFIG_BLK_CGROUP=y; make W=1 drivers/md/dm-vdo/data-vio.o succeeded
with 0 errors and 0 warnings. A full kernel/module link and dm-vdo
runtime testing were not performed.
---
 drivers/md/dm-vdo/data-vio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/md/dm-vdo/data-vio.c b/drivers/md/dm-vdo/data-vio.c
index 370d4239ba31..122d7ec1a34e 100644
--- a/drivers/md/dm-vdo/data-vio.c
+++ b/drivers/md/dm-vdo/data-vio.c
@@ -1565,7 +1565,7 @@ static void read_block(struct vdo_completion *completion)
 					       data_vio->mapped.pbn);
 		} else {
 			/* A full 4k read. Use the incoming bio to avoid having to copy the data */
-			bio_reset(vio->bio, vio->bio->bi_bdev, opf);
+			bio_uninit(vio->bio);
 			bio_init_clone(data_vio->user_bio->bi_bdev, vio->bio,
 				       data_vio->user_bio, GFP_KERNEL);
 

---
base-commit: ddbc383fddf8bd27e9e49401ce775f5ec80b8fbe
change-id: 20261217-patch-fix-dm-vdo-read-block-blkg-leak-aec2c5d94150

Best regards,
--  
Pavee Zheng <pavee.zheng@gmail.com>


