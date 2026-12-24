Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798153201;
	b=h8/dGSRF+IYjJ2t4vxOnb0c7E5Oek4bDvbAIefkhXdFyaZR6V0yCQm8vLu0msL8SIjAp
	 30dt/mEGFjvs6skSkTqE4/CPsa5X905/C24eJtuPZmE99TN404hA2RVGd2eH1j2voaNjf
	 ZAvIJWSj0mDNMakcHB7+PBqU6CKTY/2IJmHuAF9XjA+hJWX/TPsOvjhw+l0V1JwLF1YHz
	 ffFD52MFWPjTc+5FME+QTIJze4Kge3jrX69ITF2TEZOQfetVLOtQyU6oQFNxctwVPIF7j
	 OI7EayWe7QIPMV3OcQgbamEMnGLBeKQC7/PE9MVg+zA2mCCPnD3FWws4wR0YOswXmSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798153201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uVHjVARfIeJMfZH+zYPyXZOMMTAGEmClz8huxwQj5ls=;
	b=HrYVTF3nzWAThgxsrOH1/zl7y0ONnFjcrPC+nFA8gNKy843EBTZ4nq9GAOxtybUvrKbt
	 AOmIxktAAvfaNpjyqP8AfHG1HmMu7otOTui4diQWroI3mUpUPhNNa6p8RAfKlRTldmvLD
	 43f+2Odnc8mqDXWLHAetjICysl+4/e4UG/PwnXqwxtPYcg1Uwm1tinhx7cVaGyA0iyqbp
	 M5uR/mTc2TcclR6RNyhLPEIKAf2Bxf2BdqwHv64/lqqHmbQjD0gI/G3RJBVPyAf+pnA1o
	 qQq8aHLLumumLSYIZXpZa5+tG9PRsE3ARaHGgKR7bc8O7L7kMv29LAavsA4frLK2Wxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XufeROM9;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF95B606A31F
	for <dm-devel@lists.linux.dev>; Thu, 24 Dec 2026 23:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF95B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XufeROM9
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so1791069f8f.0
        for <dm-devel@lists.linux.dev>; Thu, 24 Dec 2026 15:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798153199; x=1798757999; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uVHjVARfIeJMfZH+zYPyXZOMMTAGEmClz8huxwQj5ls=;
        b=XufeROM93RCFWrDVuMPMYrUeFuILpVmEAKrNuh/lBicyFCqlI1F8kkdgV/6EA2UGd8
         RSozgFA/zPbpfMx4VjL4HYJhautAJdBsLkbhzPXrHJPxuRQDkUYB20w+tBUmvJ9j3zSt
         YblOLLKqY4tGomc4zW8SsGVXqMOBBuDujBUIGUwX4ZnVkQoF59GX4/rjFFz9akCzgVxa
         aJNrTUVD2YwUBWgV/lAS22brNu8mZ9m+Wg4REDjfW/xqnH3CRq767ym4s7y0wqwTvFIj
         E5w1wbG899iSxaZszVLpsjTQlXV8XjGDaRWWJDWKe35VvipjkjqDQ52MG5ip5S/1eV/f
         D3Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798153199; x=1798757999;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uVHjVARfIeJMfZH+zYPyXZOMMTAGEmClz8huxwQj5ls=;
        b=y+Upu3G8pvMCmPBHO3lfpqYfpOxhUKcO+EOKxRkVokxyJWgt2HRKE8kVLQxAPg+EPr
         RSMlgwRwL3K6fgNRP1AeSY92eAHluvPRm07FsNQgDBuoPjC4chQAD5Z036tPTkerWl4P
         3VwAG/6Kp+eeM6L2ji8ZawzdVSxrb4w0P4qEKNofAmdX3ANJOqRn4ckoz4exk0c5PgQZ
         mCjlA66Hn80uXf+B8R1DSWJbZtGSMC50aHB8WBL80+KysNLJqYvKpYquJAxUgQbFNUeg
         4mexE9ld2yma3yxElnevvZSOWVB4KiUfl2GT2f3XKO5uGVQVxMsFdwdGXcTVsQoRYzeM
         /6Mg==
X-Gm-Message-State: AB4q+uFjagysyPGsI8RXycY93ZkbYV1JWU701R1SLohkRZBJ6pSY9Jmg
	6cmYOgQaEDK25uQdmeba5S4yi+BmrP76giIFVUt94MlPDe127R/PvyHj
X-Gm-Gg: AZFdTZdWR54C1+CCb/V9FM48POuxCxl3Ct/QzTMPDobRqyoo5sN+HLj4i0U69qG1Bsc
	NjOqO9UBvJt4mHoeT6gAxCAmar3zd2ma3iTInKAzVE36uZjnVJmxqKxb4K73U2WtYQyx9PiVIyA
	8PWeTQk7B/nazNrCnIZU0VZVNte6/UPrjFMOmFzh8Fu8GIIDIh+mChYcM0McqeMxJJt9BV0LP82
	NH30vv4Hxi2/MBKVQDqIzubCKl8JZ64zZ3+unKYAIcBk9SEFLB32BOSmEP6xHW/3xFSDMKTCdiV
	DCIpby4b6w9m0F/XU6dpFclDMEcS5GNwZIxD44re1L1qC4WgNXEuKNvpcZpF7edejEi85gyeXgi
	aiq7qYfNFCiXqPXvagS7fBhHsJn6XByNkLBgknpwnw930uZpHeLFY7X9mkd6KMOtgTCcjBMa+YI
	YMw/QoFzlxaQSAN2NH6kmd4zrrlKo10dKFC4S9ebS9q5N8I/mkMvEAUBifC4KDblILXrV587nWV
	y9OlXYVhkkeuEB5rHPUIhUrt3pSFcEJfb+RSu01OAkhqJaY9SFNUdMGo+j/ueCeq/poIXfMu6Kx
	AnqOmNiUF/h8tb/y0TTuuAgQAXKuNIx5stGRF1humsaNxfVIDgeOZGBhaFqTvTwARFg=
X-Received: by 2002:a05:600c:83c4:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bdcf8a0addmr158128685e9.18.1798153198885;
        Thu, 24 Dec 2026 14:59:58 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm482446615e9.13.2026.12.24.14.59.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 14:59:57 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	Jay Vadayath <jay@artiphishell.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: [PATCH] dm-raid: bound array_position by the device limit, not raid_disks
Date: Thu, 24 Dec 2026 23:59:36 +0100
Message-ID: <20261224225936.66668-1-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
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

Commit 11b5cd14c0ee ("dm-raid: bound array_position before indexing
failed_devices") made super_init_validation() skip any @role that is
negative or >= rs->raid_disks, to stop it from indexing past the
failed_devices bitmap. But @role is the superblock array_position, and
it can be a valid device number that is >= rs->raid_disks once the
array has shrunk. dm-raid accepts a
raid1 (or raid10-near) table with fewer legs than the superblock
records, so a leg that sat at a high position can come back after the
set shrinks.

When it does, the new bound skips the leg: test_bit(role,
failed_devices) is never reached, Faulty is not set, and
super_validate() leaves In_sync set and recovery_offset untouched. The
returning leg still carries a superblock that says it is in sync, so no
resync runs and raid1 can serve stale data from it. Fail leg 2 of a
3-leg raid1, write new data, then reload with 2 legs and old leg 2 at
index 1: the leg is accepted as in-sync and its stale data is read
back.

Reject only a @role that would index out of bounds, and let a valid
but out-of-range position fall through to the existing reposition and
Faulty handling. MAX_RAID_DEVICES is the md device limit and the real
upper bound for a device number.

Fixes: 11b5cd14c0ee ("dm-raid: bound array_position before indexing failed_devices")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
---
Found while reviewing 11b5cd14c0ee. Reproduced on 7.4.0 with dmsetup:
a 3-leg raid1, leg 2 failed and written, then reloaded as 2 legs with
old leg 2 at index 1. Before: "raid device #2 now at position #1" then
a resync; after 11b5cd14c0ee: status AA immediately, 65536 check
mismatches, leg 1 reads back stale data.

11b5cd14c0ee closed exactly the stack out-of-bounds read its fuzzer
reproduced (array_position == 256), but a valid array_position past a
shrunk raid_disks is a legitimate reorder case that was not exercised,
so the new bound turned a bounds bug into a silent-data regression.

 drivers/md/dm-raid.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/md/dm-raid.c b/drivers/md/dm-raid.c
--- a/drivers/md/dm-raid.c
+++ b/drivers/md/dm-raid.c
@@ -2420,9 +2420,12 @@ static int super_init_validation(struct raid_set *rs, struct md_rdev *rdev)
 		 */
 		if (!test_bit(FirstUse, &r->flags) && (r->raid_disk >= 0)) {
 			role = le32_to_cpu(sb2->array_position);
-			/* Bound @role before it indexes the failed_devices stack bitmap. */
-			if (role < 0 || role >= rs->raid_disks)
+			if (role < 0)
 				continue;
+			if (role >= MAX_RAID_DEVICES) {
+				rs->ti->error = "Invalid array_position in superblock";
+				return -EINVAL;
+			}
 
 			if (role != r->raid_disk) {
 				if (rs_is_raid10(rs) && __is_raid10_near(mddev->layout)) {
-- 
2.40.1
