Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063231;
	b=tjW4K3tUa93O6CfrY4rnbuNYh1L2EWwhAauBS7pBWkoMKJ2Q5POBvZavl4fX31tJPNzb
	 ylgkPZ/cuZtTUyyHGT0tjDLBpvX/VBDbYvAbSLi04/MylzxV6ctqL/CQWUrTKRsUkxMIz
	 Jt5eVWXc5XBZdbqlOB2KOvUA2j7bVhiA2HasJXfS7PQ1D46UX9J7JsQR2EIxbg2aNY+ta
	 TfyIn5KjZoF/AxlvWcW5Jn99RRkwoF+PPRL4u1UrbhQytxtdigmjyqiZxOy/TxJR/JigL
	 EKPVhkdenacvhdsVN4edV7PutqP1UBRgjQ2Frx84I+C9cxQ0PCD3ZqSd/LUBA42ie4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nKW0ygY+ZRbJKMAuc0hDt6Xe++SkVaN6uVm3JumCZoM=;
	b=bxb8arpGj1BQzHSCJanaLyQZDmuSqfhvVWfZunmh80V17YlIMXHMLopWFdZI47KIo70R
	 we6wg9ZzDQyshBYTlGHguh83P8x2KyPIcuZX6fBhavdMnGTGLELMD0/RvpfpuUI5yP9UE
	 Gd+xjk6lAkCIv4VcV0xuNbRGr9bPWEJujEtHYIDP4R9SjVycmfT98LejcKcHVMiGo0b5w
	 sVTEEW6lZegydKFKrx+aax4aGlNWapXrKI/U7BKPmUZM4L9kU9umcc63NGImgxOU95cjf
	 9Oj5n62R6ce6+I4+CEHNIWHSyOwoMgUwr0dk4zlEf0wmhbtlLeMsUCyhsGiiWhzPwSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvz.org;
	spf=pass smtp.mailfrom=openvz.org;
	dkim=pass header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=YnK8zWZZ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54921606A698
	for <dm-devel@lists.linux.dev>; Mon, 30 Nov 2026 18:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54921606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvz.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvz.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=YnK8zWZZ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so90357775e9.1
        for <dm-devel@lists.linux.dev>; Mon, 30 Nov 2026 10:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvz.org; s=google; t=1796063230; x=1796668030; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nKW0ygY+ZRbJKMAuc0hDt6Xe++SkVaN6uVm3JumCZoM=;
        b=YnK8zWZZFDyT4wloHDe0VlVjRVrV0RwnWf2pPfMw84gZiu3EYPnq07vdhX9GJh6tIi
         4kY+h9iIwawJf0PncWsMkDr54L0Et+vHmnw6IKy0m4lTFS+fn8H9TO+XjKncbsW/ljkY
         GO+U3ZwmrmHCc0RstcDjl8CJI3fwqMKtEp11qDm03oTtD/ptvwFlRaqh3BQhi3GpdEH0
         DgE/hrzklLL+oAHFk2V4eLl4UQUsJOLIdzTK/mUWCGmyoygAKG+4Em5ZSsAGHXkdDKqS
         fGOzDNfpy2tB/Nvi6oSVbbNPGo8qXeQjL1Vd2a9t0rdIH4sy0vGrXSCxU2cCSzrVqqzL
         cI8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063230; x=1796668030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nKW0ygY+ZRbJKMAuc0hDt6Xe++SkVaN6uVm3JumCZoM=;
        b=oBH7xsfscDAx5xoWD/R5zbGuu1ee1HyeOsLr0drqP5f9av4XoTnT8LaHIU3b2s7gs9
         ZAygO2dAMGINcv64oKnyTVUXltrjsGpRTzzNbYiG8usSgZH93eRYFBLfECagyFUW0icp
         nUg7qjn5NUugPuGiF/VgLhwcY3OqM8fePBVqzSr6eJO6za07OpYh4mcfTlhrOqI43SAB
         o2rowKyodDU5BXv+W4K+1m7zdonUIwSVVSDE3vHpV5Wt5/PsiWX/eXryp5VdIUyv6bGe
         nwd244+ejP5wVMXk+ytqlU9D6V8yKT6TMAvjgfV6HgWdIsyhm1XjOhPRFZAsWplayI5+
         NrUA==
X-Forwarded-Encrypted: i=1; AL+hErEoKLo58hkZLOwnLcZ13Sh6d1zbDQqa9i9otmvL+4pGdHkaiSLryM6CzM4z8VWGLNyEeI+WCp7YFg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+oHfckqFgUpKnC0FFA1UpN6xibZ1Lfw0EGeg56fLHOeFJ+x7UM
	lq5KB+YilXHypSXfgqi7j2IRfoa21NzTsXoPrQTPCvNbdByGd9JKm3uExBTXKiBl7vHUjMvPkpg
	m5k2t
X-Gm-Gg: AZFdTZeop1ZXLFiawUWG/G8HxqsdT7lDUHBRRUtCpDtjdgLvhFOBIsq+/sQlXr/QBLv
	BPKbTatFqkIBxDPGKyyDIDp34RElhqSR6KgvFmzEh5zqvUmG/k9dNQUP+fpIAoMkQE7Sw2KV0wn
	tJC0X+aIReCmSTd7L+y8KvXH2HLlV9P5d6h0NcTc5YnZ/N227q8Wdi4cc7MaU8RVnRLZPo1SFeg
	o0wJg/kHb2wU1WPsOoZS6R5qgo/RVo9j1mXJpNllYfQ/5mF+Q9FoXOyZof/If3LuZ2UvDVntljp
	vxktEpVWx9vQf8DUuhZVYvLyxlg2x0OidoAtc2G4Yhys3NTrT6+MtD40xa7XmkNQM7Fa8wB3TYY
	qyzHCUsoxQj528eKTI2zYWf9rI1u3By6z6kdYHRW0mlYdSg47lzeuaEyKqpyFuydKC61z4qNb09
	8ObZihd7mnD3sxgdxMiTfz6CbxLtbQJ3g7vPQyLpCpL4KxQRluiGCg3AosI5E8RcR4eukPtwRYZ
	lws7d4Ys/fofSuXwu/x9QApg7yFFObwWTjrl5GTZMSwjSI+vBExlEal56jBQ45GoSRWz6cjXPF+
	n2gzQPDgCfOJU2yhJCypmXTAOqg2WxWk8QPaeEn+CY6ey97U
X-Received: by 2002:a05:600c:19d0:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bb88824b18mr692948395e9.33.1796063229743;
        Mon, 30 Nov 2026 10:27:09 -0800 (PST)
Received: from artemis.sw.ru ([2a06:5b06:b600:300:5748:a9a4:9c41:84f3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm63908482f8f.7.2026.11.30.10.27.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:27:09 -0800 (PST)
From: "Denis V. Lunev" <den@openvz.org>
To: agk@redhat.com,
	snitzer@kernel.org,
	mpatocka@redhat.com,
	dm-devel@lists.linux.dev
Cc: bmarzins@redhat.com,
	thornber@redhat.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	den@openvz.org
Subject: [PATCH v3 3/3] dm era: construct the target suspended
Date: Mon, 30 Nov 2026 19:27:03 +0100
Message-ID: <20261130182704.2728591-4-den@openvz.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130182704.2728591-1-den@openvz.org>
References: <20261130182704.2728591-1-den@openvz.org>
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

From: Denis V. Lunev <den@openvz.org>

era_preresume() resizes the era array and commits the metadata in the
thread that resumes the device, and starts the worker only once that is
done. That is safe only while the worker cannot run, and nothing makes
it so: struct era is zeroed, so era->suspended reads as running from
the moment the target is constructed, and an rpc arriving before the
resume wakes the worker alongside the resize. Both allocate from the
same space map and take the same metadata block, which corrupts it:

 device-mapper: block manager: validator mismatch (old=array vs new=index)
 device-mapper: space map common: unable to decrement block
 device-mapper: era: metadata_commit: pre commit failed

Every commit after that fails the same way, the target reports "era
Error", and the writes it tracks fail, which takes the workload's
filesystem read-only.

Userspace gets there without trying. multipathd asks every
device-mapper target appearing on the node for its status, over its own
uevent socket, to learn whether the target is a multipath map, so a
target is asked exactly while it resumes.

Mark the target suspended when it is constructed, which is the state
start_worker() already assumes it is leaving. The resize and the commit
then run with the worker held back, as they must, and a status query in
that window is reported busy rather than served beside them.

Fixes: cca2c6aebe86 ("dm era: only resize metadata in preresume")
Cc: stable@vger.kernel.org # v5.12+
Signed-off-by: Denis V. Lunev <den@openvz.org>
---
 drivers/md/dm-era-target.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/md/dm-era-target.c b/drivers/md/dm-era-target.c
index 29b0602e7849..d40a98169b04 100644
--- a/drivers/md/dm-era-target.c
+++ b/drivers/md/dm-era-target.c
@@ -1557,6 +1557,7 @@ static int era_ctr(struct dm_target *ti, unsigned int argc, char **argv)
 
 	spin_lock_init(&era->rpc_lock);
 	INIT_LIST_HEAD(&era->rpc_calls);
+	atomic_set(&era->suspended, 1);
 
 	ti->private = era;
 	ti->num_flush_bios = 1;
-- 
2.55.0

