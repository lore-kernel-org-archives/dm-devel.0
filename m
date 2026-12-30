Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655366;
	b=0UdgIJzTmGJPDR9QDzV5mC7IhzcKcfdqHe7HkoSe0kNU8tta8pnBudaOwDcghVvh49Vy
	 sGfUcdWnaEmqy30AHE+O+KjkTUzD8gdropCxqOy61PlurTe6FhEPXnJS4vbTktX7TetMW
	 u5V/bNgHttJGkm01Ess4yUhgz+fU2NmKUnyWEDpG7OqYSMtCGs9MrBEK2hMJK6f1iqCTs
	 BXcNXn2sZPfQ9aIwhm7nUf7QHhPvp+SEUrfF6Ys9ggaRMoOLnZG78s81cdEVqVjs4+X1j
	 FWXzV5OYlJ5BQ4ihaU91qqxToeXrM3T64x47LDuo9NTuEbXbQzksfUUBj8wb9suq1qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uLCTd2pJAadhP+79SziPXArmw6VHcmU7gfeieMLRJoQ=;
	b=FPo0BdQCqqNJViniuBnxzoGN3dLsPW/1qg5ihm8+GmpTUYgybn8vqCVq7e6sQfVAE9i8
	 hhAc4shFKaCjVZpwXbaNzhGq0lPDBL16csdobkJs9NmHdsVR3FVXuvGf2rDL+04rYJkZs
	 zr9hH/Jmbt2AadZQXJkfF72L/ZU2JdGpe9+tyvKCirvlBF7cDqHkQM7mQfFzjcGWRqd4W
	 TZE5dSaqZn1OSESn0tQUic3E8pxl5a2QnTe+trzpwwNzHHynXpMR947ydAu+8YonRwQ5c
	 KZon/9luM5HMK5j7K2LwCVLWIOsY9GIx3FjooVw9aSiHUjppfP59mXS8GYStR68XyWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbo7BhfW;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 268B6606A683
	for <dm-devel@lists.linux.dev>; Wed, 30 Dec 2026 18:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 268B6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbo7BhfW
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38aa699ce1cso12490485eec.1
        for <dm-devel@lists.linux.dev>; Wed, 30 Dec 2026 10:29:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798655365; x=1799260165; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uLCTd2pJAadhP+79SziPXArmw6VHcmU7gfeieMLRJoQ=;
        b=dbo7BhfWqGJaXBALl0ms0oqKU01VAiqH1iI5sgDdPX1Cva2ZhMvJbcyw3/VJspmGqL
         z3XIOZ7NmHSVALdDUWotGyJEB7Go6ctdd4YTuVHNumdPS8EZclg0v+v2yPvXmWU7Lxqy
         Gg4qAn9jGO++TIPRamepPkG+vj8vISfsc8M34A8sIC0GeD+YopRxNCrh6wPBnzIh6jnZ
         ZTna+pZd/m1lasAFtn60YysgOUzp4iiczWsGneo61q2wJkPE+oP1RAwl5zl4NLPHkeTp
         zQpVvA+d/w2Ix9vWrDFZ840mgbQt/tP2F0EQiVgF8DnlWigwySlDGNCh4prYJG649yce
         PDqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655365; x=1799260165;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uLCTd2pJAadhP+79SziPXArmw6VHcmU7gfeieMLRJoQ=;
        b=HUobDkSvwav0j2vpbLB4i7pFjXnERdn4KqhPmU3h9MiqbSR8r2lDe1KEwVcqQgkw06
         9a4U5TSmwsuidRJGs3w0ypoWODbXE8sYDcyDbIxjXax1O1fxpAP7poOpDESssqgEX/Lb
         hUdfOqsveLi0XotW9G4JAClTbgPlcWjseh7w6ij/tKgIQ7vbFBU1Rkc3CU6qZhrpafmb
         espqWgZbmOUnkLRwtK9MokXYc0IrGEXjB3UPF69uGxcHXBjIlpPpIw+XChoE34e4N3au
         pylGXBLl0Y33/mQuZ7D9Wst45owcF4OQUQyJhP/wNWzIJ70OpeM7K0bnNJXkEW3JYQXX
         6xcQ==
X-Gm-Message-State: AB4q+uE2qjytyanEc2TcYkLusaMZkXnrgsVRv5K1ELf2tpp2O9CDWGhI
	5aGBX/AgCYPUVfiHyZunvG/ZoG3i3Q/3ayw5Imlg+uzUZRFvlR/l0I0j
X-Gm-Gg: AZFdTZdmhB/KQrjbpQ7O1T9FIm4GNcmRcA+5GbwEyXfc5cAIHunZucBsjEi31f1QVK1
	Mss8quate2oaFsX/MYKqjkcfMiDHT4pWKjscjzyiFWLZUD5vXVBjRg5GIfRrMejdaE0qqj+shZT
	jTMQJumZ1Q/V+tOxcvC4GzJ83CP3bHKm7hNW8ZDRo8+7LH4bvO5EG3ryg+3ahyR47hPDIvvVv/v
	2G5sBJOGqksl8vNTLgykeMwFgzaFDb9glU3xlpjnlGpuwNZ5dqq9PHOg2mqPi2wciuplNoC5udU
	8xchg6HxLQo6ZXhTidinpOQg+Cszmp5sT0bsDgBTltNJ4qgk9t1WYHMKH9voGqH+Lzxvk3iDXtI
	8q0wCzKj5S4p71R6pbvHee8CpaOJcny2M2dAD4lC+qadlcpSTz+Pvnuyg7SX6hLFexNWeNENRbl
	EQNL8hE3aQQiI/KfwkIh4PBSlJ6BCXWFiJkyXu2DYqQ4dhnkHXJaEgDz0djV1qbUnTMpQaO5UIQ
	TLJVudYsWZTm6yqGV5aPerIWjP1P0pcY2mDazrKkOB+M5Bcr1pcPgI0kAHNRp7zCSyEASLU96pK
	fVLCxlirxFWVbJhdb71ItZlyi2YcaqCwwHKMGCQxmH0gqfPdHoBCJvpVZXGsJ41rMjsnE12tkhC
	bpMyO
X-Received: by 2002:a05:7300:7312:b0:38a:bdf8:e70b with SMTP id 5a478bee46e88-38b278c53e8mr35788580eec.24.1798655364609;
        Wed, 30 Dec 2026 10:29:24 -0800 (PST)
Received: from localhost.localdomain ([155.69.193.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm85393937eec.0.2026.12.30.10.29.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 10:29:24 -0800 (PST)
From: "Yaoqi Guo (NTU Singapore)" <ianwalls0903@gmail.com>
To: sashiko-bot@kernel.org,
	mpatocka@redhat.com,
	bmarzins@redhat.com,
	snitzer@kernel.org,
	agk@redhat.com
Cc: dm-devel@lists.linux.dev,
	mtsai@redhat.com,
	hexlabsecurity@proton.me
Subject: Re: [PATCH] dm array: don't BUG() on a wrong nr_entries when resizing
Date: Thu, 31 Dec 2026 02:29:19 +0800
Message-ID: <20261230182919.5349-1-ianwalls0903@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-289664@kernel.org>
References: <sashiko-outbox-289664@kernel.org>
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

On Sun, 27 Dec 2026 16:19:16 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can returning -EILSEQ after shadow_ablock() leave the caller with a stale
> root pointing to zero-refcount blocks?
[...]
> Unlike dm-cache, dm-era's metadata_resize() (called from era_preresume())
> does not abort its transaction on dm_array_resize() failure.  A subsequent
> resume retry re-enters dm_array_resize() with the stale md->era_array_root
> and hits a refcount underflow (-EINVAL in sm_ll_dec_bitmap()).
>
> Checking ab->nr_entries read-only via lookup_ablock() before calling
> drop_blocks() or shadow_ablock() would avoid mutating resize->root and
> space-map refcounts before returning -EILSEQ.

The finding is right, thanks.

I tested v1 with dm-era (mainline 902b6b938e50, x86-64, QEMU, KASAN),
growing and shrinking the device with a wrong nr_entries. The first resume
fails with -EILSEQ as intended. Resuming the same device again prints

  device-mapper: space map common: unable to decrement block

and fails with -EINVAL, in all runs. I did not see damage on disk: three
metadata blocks had been written, but the superblock was unchanged after
both failures, and with the count repaired a new device could be grown and
shrunk.

v2 checks nr_entries with a read-only lookup_ablock() before drop_blocks()
and shadow_ablock(), as suggested. Both resumes then fail with -EILSEQ, and
the message is gone. The counts that are refused are the same as in v1.

Other errors in the middle of a resize, for example -ENOSPC after the tail
block was shadowed, still leave dm-era with the old root and the lowered
reference counts. That is from reading the code only: in the one -ENOSPC
case that I tried, both resumes failed with -ENOSPC and the message did
not appear. It was like this before the patch, and v2 does not change it.

The tests and this reply were done with an AI assistant (Claude).

Yaoqi Guo
