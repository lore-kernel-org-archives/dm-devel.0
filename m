Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687383;
	b=orJ54qhE/oM8il/NsRbvMwnXvsFcsHD+gITK4v9UDIrU1BYZaQdakFFE+FdKLkc80a87
	 DEnmQEowePdQE3VoUOn2QbFhs0WIsWSxQna0cBx52u9s4lQuPjRAa1CLpn47Y1+aXdeRZ
	 38JpVRxIHLYvlxae8JuFSCau8HNEIgaGGMIcTvi0E8z+pyhju4n+G7vEalIPrJMnpMQ/G
	 bhLswcvvBOnRtBBk6Xq0uURIuCLHHCndQfvUCmmAutKrdAT4d/zwivgcU7YXNhsnWvX3U
	 1V4PdZWIU9sl9zzHKu6eaVn3Xj7BCGF2cMQr0Sh6SGsxz5vJaDjuOIC3Cvhr/eIaTXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eFdyF2ZOtkjaEdz0z3k4jnUwTNIZhOSGEEOzHy/I6kM=;
	b=pO4MgL74iev89aZlytbVYMQ1azhKkSFmTOK/YRw3of7VX8JlHy0IpaAYNwPEqe9Sk/4B
	 ZXmfukQ8R1lpeFIrxg5o3KzYnObwqSyMiHVSxmCWcmOMV0QR1MDNt50LV0HX+QboCFBdP
	 rHMQrGYyX858R+RxcFxVa/iqgxevlt3k48BB5Wf9ncCa59JI28KwDjCRaRR9VpjV5J5xo
	 lsvTzMKYQWOH/iUYLRQyb3hs1RvFMESFfwd4t2rKSlE+EL/OwCBqN7IeCmKjA88Xxw15C
	 Bh95qyaqMMPLmR4kM21ST6iPwLG1GI1Y1kFrnMHleZbE/s6hmn3a/yJg4E1nyPU/lRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4Y9QHGB;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44D5606A31F
	for <dm-devel@lists.linux.dev>; Thu, 31 Dec 2026 03:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C44D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4Y9QHGB
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b7839816d1so11219529c88.1
        for <dm-devel@lists.linux.dev>; Wed, 30 Dec 2026 19:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798687382; x=1799292182; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eFdyF2ZOtkjaEdz0z3k4jnUwTNIZhOSGEEOzHy/I6kM=;
        b=z4Y9QHGB+hVqRqJ65EtYN/mSeto8pjB/AVhe4lkFbUKfHVusCnZzTKmb2e8BwJl+jY
         KCYQ04eZvmyi6gmg4GFn02GxzIILJ2PHRr/5hiA09Otm0QU5y2uuVlF3rZhrvBHTT6az
         rQepM1V1gOMiHaBf8JwxH5UAh/gtH8nFC85v+iDhc1wzNoqm/ZMcsIHVUj/8gT83hz7e
         srzKMlKPAvUHayyyuZizkZviCJiS+X+y3iOX343/DJK5S5+jmeaIO8MbAjz6BI0Nt3H4
         2chwQVHAVsW/mGcl/1ZjN6tSkiqMtQEahzT5f/3rGW4zFy5mqINMIkIITEApdW5ZMccz
         p4Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798687382; x=1799292182;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eFdyF2ZOtkjaEdz0z3k4jnUwTNIZhOSGEEOzHy/I6kM=;
        b=fBQcOo6zH/T+MjYml3zDL4FQUuTus1tQOf8wvObHhuYsiPXNUOnZx+R3+E86O6wFCJ
         gvVKl6lKW8X1BrsAYbt1jHBdA6Jr+DKqOdb8NZwIBrm3IZWSTCpq7A6X7drMY3xB8DJj
         lMJvYQAm+WUjQvDx5/7kSFzj6PxTmf1XWxVii9m0dHnbNwldxS2ooDoPXhi21yP/qog9
         3qJyFCnMEoB+hN6vmYPLWL78IhCmvbZliGAkR5nj4lVd12CBIeP1bOOYockqC974lGw3
         IjgHaivXAyFnVA943JIrMh+q8dRL/VVOx5C8C4Q0WjCYBeYyeDZL1sNyRl0p4J+nu3Ba
         D6sg==
X-Forwarded-Encrypted: i=1; AL+hErGRCPf8bMX2lY0SNyfx22hLJACz0zl5PDpBf0HG8rIp30sCpxCxQDUqo3SssmB/ttyOpjJ7uubblw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG+x38aujiYqiC6q0nGMfp4Ebzp0zKE52FZmZYQJKhaqcZ8Oavz
	MILwC7wW+ZVdNTovFqTDbTaFDXXJ7BQM5c/xq7KTPNjdz4yDAjCF3Llm
X-Gm-Gg: AZFdTZczxDqYmwVZ7vM4snagtkAlaE5knh+ezjfK5gtA9KpNn7nweNIsDgl6c19rNZ2
	X4BxJxnYpDr6bIU/12KhMp23DH2tzmMZD5lYOpMyzHdYvl9PVghx9Z50ZQB3yoN42OsJsfqM6y9
	iHYWQjOt/l+QGyt25FUn9fkFxPcnzPogxd0ZyGyp2wSanoq1qE/+u+3u1zKdl1B1cSFF0WxG/h3
	4/a+s3T58pN1Xm1oqopyCHvFWMAW2hB6Vn3Cy2MOiqbcw/z61DcWZIuCO8YcaiYDptPWPGpARzp
	XumkKa0W1D1YFwL1Gm0vYwqufz7VRc0DWRLrHfpM3eo9vpd8UwSybejj8TverQ1fZtVNEM/UW+o
	pkN0LTiU59sEpkwsEuzZ+A2tYUPVgTkpog2mn6M+ZEYpCYO1MA8AyGisZ+IiPPpKXh4RVdFlFMz
	rOiWWIibS4PfTTlfryj46WyZV96bNagJxzJSteZ7EH4o6KIALCGUoa4mfXE66hfBgi8cBDWmSvS
	9DWTV26q5OSvH7zMu4dqAlRAoXUxhhFSJUhe6AKjr4uKj8BL5a1qJ2kX3CPAFWujF0NAaIV/+cw
	NKVo63qnZJC29Vzw8I0oOtmPzY/eahYd5DISZFxQb2j1vJVC1p2YmHe8KBcwAZeC8+mBE4N6yDd
	n9H9b9jDHKAY8FxOD
X-Received: by 2002:a05:7022:b190:10b0:1c4:4be5:c872 with SMTP id a92af1059eb24-1c9b76f9b75mr28739428c88.10.1798687381864;
        Wed, 30 Dec 2026 19:23:01 -0800 (PST)
Received: from localhost.localdomain (144.34.141.108.16clouds.com. [144.34.141.108])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm110632660c88.10.2026.12.30.19.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:23:01 -0800 (PST)
From: Yuanye Ma <yuanye.ma20@gmail.com>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>
Cc: Benjamin Marzinski <bmarzins@redhat.com>,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	syzbot+edd08eeaddccb89712ee@syzkaller.appspotmail.com
Subject: [PATCH v2] dm thin: zero-initialize pool metadata struct on creation
Date: Thu, 31 Dec 2026 11:22:53 +0800
Message-ID: <20261231032253.449777-1-yuanye.ma20@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231031640.448702-1-yuanye.ma20@gmail.com>
References: <20261231031640.448702-1-yuanye.ma20@gmail.com>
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

The pool metadata struct is allocated with kmalloc_obj() and only part
of it is initialized before the pool metadata is formatted: the space
map root arrays (metadata_space_map_root / data_space_map_root) are
only partially filled by dm_sm_copy_root(), which copies the root of
the length reported by the space map. The full arrays are then copied
into the on-disk superblock by copy_sm_roots(), so the uninitialized
tail bytes end up written to the backing device.

Zero-initialize the whole struct so that the superblock written to the
device contains no uninitialized memory. This is observable by reading
the device back, e.g. a partition scan over the device branches on the
superblock content, as reported by KMSAN.

Fixes: 5a32083d03fb ("dm: take care to copy the space map roots before locking the superblock")
Reported-by: syzbot+edd08eeaddccb89712ee@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=edd08eeaddccb89712ee
Signed-off-by: Yuanye Ma <yuanye.ma20@gmail.com>
---
Changes since v1:
- add Fixes tag; the intermediate space map root arrays and their
  full-size copy into the superblock were introduced by the same commit

 drivers/md/dm-thin-metadata.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/md/dm-thin-metadata.c b/drivers/md/dm-thin-metadata.c
index 8fca13dcbe53..94f4081da654 100644
--- a/drivers/md/dm-thin-metadata.c
+++ b/drivers/md/dm-thin-metadata.c
@@ -961,7 +961,7 @@ struct dm_pool_metadata *dm_pool_metadata_open(struct block_device *bdev,
 	int r;
 	struct dm_pool_metadata *pmd;
 
-	pmd = kmalloc_obj(*pmd);
+	pmd = kzalloc_obj(*pmd);
 	if (!pmd) {
 		DMERR("could not allocate metadata struct");
 		return ERR_PTR(-ENOMEM);
-- 
2.98.0

