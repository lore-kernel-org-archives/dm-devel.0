Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797825546;
	b=kBAzcBzyiCa+FF3nYmZgUru/KMtfSXaPEf4GDDovqLWarzh/iLkUqzxsOES824ZnW2rk
	 x8K7x+dRD9WNMoicwzN+C8Bsiw1wkBLm9vA1C0Ydt7RrDCA4VCv7QcdVj45cFc5AK+i5I
	 i+Kyb3w/SABYSVR1aqbSC5kxkodejNxgqFNLTiy96VKYLdRS1RqtliNcv7jgaXsvx0UO9
	 KQwZ8VXo3hf6Yb7/6CA0kKYcINvGh9SDcZ8MnwEW+3dWDVx/EsFj6rWNg4nKPEiFF9Jrn
	 b/fyiCTW2EK2nWWcncOV7rDaD58qJpMAw6rY2aqLqqG1AwOCxLJ0oPNQt5M8q/eQXtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797825546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=obP6kjMDxsqNY+8iivtwHDdp3OpnFlp3bKThghyvT0M=;
	b=T1X642rfc9W8uEd8sTgc2xpDlY4EZBsFHj4MPY+Xb3BtTGeZLgnvpX/FlAO4St3zBaHL
	 wspH5eLGEj+nTgepeZ158sRjCqZVJWSDdr6IFbVlzjbAT5kWpmEMPmyJUtg2jSoKuBf66
	 BSuj4MjE4nX3ylyqyJJddI3qVtBs55TrTVW/Zj5H4J6qKLHBscGnGPLGHM9j0fMDjY0Hg
	 mBEUQ8UTt+n6bNzaTf4XSlZXTfr92p6N4VxJlNa7WcTYo2z0daqlxt3YSmIrCe8kt3MQj
	 dqHDh6qeS+yj6VrCMVDvIqWmGE1m28gK5tbGup+Sm7Nwyw36YdUuL2qlyOST6pFiImg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fAhlcmSR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B663606A333
	for <dm-devel@lists.linux.dev>; Mon, 21 Dec 2026 03:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B663606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fAhlcmSR
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so4056158a12.2
        for <dm-devel@lists.linux.dev>; Sun, 20 Dec 2026 19:59:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797825544; cv=none;
        d=google.com; s=arc-20260327;
        b=OopIWux2iiu0vgsd3nnu0v9BY2AOA8sbhuaB8PyDAsiLTg2iQKXuTkdasKwNRbqmMH
         wwa6Yh8wrTipUPtu7tSewIYj2iGdjLcIDj8pWtD1eTSKbDrYZx5K5M37Tvs2uPb3o/Vg
         OEWkTaGHYps4fedvjGD1HGpfMXcoFIGwuTwHRk2R7L3mYUPDDFbbxgdT7sFpjSRqwZ0u
         Cz0bRqiWQhZmBoR2ESKWKfa09HqMHH8VKkVtRiiQ4YErwGh7ku/8u9XZKKXz915IG+qr
         ZPDTERKbBiQIW5HAhH5KG55+xdwIVscVXzCak5BtteYRtgelHNH9SrggzlWSaBL56EhG
         4YSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=obP6kjMDxsqNY+8iivtwHDdp3OpnFlp3bKThghyvT0M=;
        fh=wrI63KEmqnv8pw0jbgyJjsLUYrFdm0bwvL54gSqMSIU=;
        b=H9kb+Yk3jFPBgBvItrQx1nleuuITNiD89v48CmhO2wTpTPYCXvs4AEW/MjLo8WFQgP
         tKiIpRL+x5YIT4UTiPj888CXZu/egRWcXyFLHle8zfT16lJ0Tdus2rHYsysWROEAzi64
         CUkkFi8EFILD7ok+VB3fvaJwGH6i6duLYtEDbNNriorAhqo4tgJhiaAfSwW0rqXw1pbh
         i9dlTqVx+/IZqzaW6Cyb1t31jbz6sjRRk5enGyxXqy+elK8howsPJ+4/BmaP1Ag3/BcD
         t9btn0ex6Lb0suuxHl7EJSm0tGvT4XAzdWTpyDKiIFaLOZXXoObuAeRU7G7aOsi6p8Dk
         5wXQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797825544; x=1798430344; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=obP6kjMDxsqNY+8iivtwHDdp3OpnFlp3bKThghyvT0M=;
        b=fAhlcmSRezwMIe36nFlCVCcPMhW5MKRS+t8W1DkqezS09yhRgMOwLbr0rGrTyoZ7rq
         c+TNrptImY/DOyyljKqylfegcYAcEaATUhXoDdWvF0UMLvuqeLQkJlsQTxC6lmHFNdLo
         8/sq7MbRwyy5566OmfnmrS0VCvoVWEwP9Mwr6x0A797xWt/vth3eR/Z561mFpT0yBmWk
         2lVqNhfEU6Jn8U1uEF/7+v1s32R4NokuReRPYOlD9lk6UTsn8skc7Ey8jGm239K+Owfj
         M6sZpNC4VQELXRpzh9xFtvroF5tsfCufpuvUPjrHCbiTg8yz+XEIQM1Uq0aB5DAWwBrN
         wRFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797825544; x=1798430344;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=obP6kjMDxsqNY+8iivtwHDdp3OpnFlp3bKThghyvT0M=;
        b=A5kl1kKUifPq5m4aull+1EmwTNLjoXc1hUvenxZOf6zR0odrBZ+551FSmDMfracJHY
         Xm7SncK6zBw1gggtP9EE467DSlnU+44tuVZP1FMDXOanf7WmIOMqYfCxOfg0H+rxvAGE
         zIMFmJspXNK+SvzNqRrnkTSZhMFDr+Ds5zp5NCHpElhEDtbV0BXZxL8fCvr4isXau6bA
         USzlQdphSpadYvDqZy4WvHy5JiLM63WgwvN836br6PnuxIcqcun0sX1UIJ9zXudyNJDB
         7ZBvWtAWHytsBVXaYlJowGp/g+SMl7Hg/GdBb+SkQhnGRb+40GRkwZJkhFtUFteg+ZEj
         +oRg==
X-Gm-Message-State: AB4q+uEE3CRUKAAMq4Uha8bpGzi3RTv417CRaAJ87Vr+EAAvaektDCIA
	oxhLOE+/xd/2vYiHmpDA4eCwKhNvFQ/21vHwiBbM5eH8QEeDuwWvBN8qoVelfWmZZ0ZVd65rhh9
	Px3eDxQnEhDka7jEYJnK/P+yr74SkLjBmSVL4jjM2
X-Gm-Gg: AZFdTZfQKTANSAXvkEYDgRjaenBPkVPJ470FIgVJSZsvYFryB9MakR7pYa4nBNBTChJ
	BsOxB7qJK/tiblmai/ouXBT8/6oc0Pr1ahvTcCGc6al8NVVSov9JWJY/ro2kXtNDIy6iIYwwqbP
	DifxEpMBK5S8Bp/00HL6bt8xwjh/rCf9j+PhwL1EUZI7KpW4/p9gcXovzMc3Thxzx/ySIRKC7Zx
	ygy2tcXHHP0D3+SW4IoU63VNaMt4Bsu9Tm70b9p2B0TFKmZBITR/jimDk+XEPah2FDT2fyEjRmD
	cEhmAVl/2icYla1d90bWxU/0jNNSDx3I9xbtPw0MgW7FSEKKs7WEFENo4OkrjOl30RRaHEbgBP3
	A1J5eJPa8qCXDV12Sha+xbpcMOwVaJNQjX0OuUXt3aKd+vflB/cW1TvOI0PkH4Mr5NpF1VGBqOA
	XSj87odEk1FNKsIYgZ9ry591zRvVp96mrtdGbwz3UcbdEOt5DULqyGwbK7/w6yHem0W2Tpaa0hm
	Gvv41GnanwtqXUyqofBOHHA4Ka9tC6RWf1YJTcB2K7oKg77PSN1ExnxGnk=
X-Received: by 2002:a05:6402:c70a:10b0:6c9:11c2:3baa with SMTP id
 4fb4d7f45d1cf-6ce6498a7b1mr1779163a12.23.1797825544205; Sun, 20 Dec 2026
 19:59:04 -0800 (PST)
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221014744533dQdG6gfVp9dHi8fqFQM-y@zte.com.cn>
In-Reply-To: <20261221014744533dQdG6gfVp9dHi8fqFQM-y@zte.com.cn>
From: Sarthak Kukreti <sarthakkukreti@google.com>
Date: Sun, 20 Dec 2026 19:58:51 -0800
X-Gm-Features: Aa3M54p1taP7QiYUmb9HVmPR_Lpyf7mlRwfOB35rkln_Mo2_UK-JLInpTY5LkT4
Message-ID: <CADR0QSKOZEKXGyd0VWOctEB3C4odEMuZH1HVRp3pT630hB6HDQ@mail.gmail.com>
Subject: Re: [PATCH v2] dm-verity: document the scope of max_active
To: shao.mingyin@zte.com.cn
Cc: dm-devel@lists.linux.dev, agk@redhat.com, snitzer@kernel.org, 
	mpatocka@redhat.com, bmarzins@redhat.com, ebiggers@kernel.org, 
	bgeffon@google.com, stevensd@chromium.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 20, 2026 at 9:47 AM <shao.mingyin@zte.com.cn> wrote:
>
> From: Shao Mingyin <shao.mingyin@zte.com.cn>
>
> Administrators can tune max_active through sysfs, but the mapped
> device's disk name does not appear in the workqueue name. Show how
> to find the current limit using the device's major and minor numbers.
>
> Explain which work shares this per-CPU limit and when verification
> can bypass it. Clarify the try_verify_in_tasklet description so that
> it also covers inline verification and fallback on a cache miss.
>
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
> ---
> Changes in v2:
> - Show how to look up the workqueue by major:minor and account for
>   changing IDs across table reloads.
> - Describe the per-CPU limit on active work items, including data
>   block verification and hash tree prefetch.
> - Clarify when try_verify_in_tasklet can bypass the limit and when
>   verification falls back to the target's workqueue.
>
> v1: https://lore.kernel.org/all/2026121618275562926dldI9YZxdvJ5Ovov1it@zte.com.cn/
>
> Tested on next-20261204 in QEMU with and without try_verify_in_tasklet.
> Checked the sysfs lookup across a table reload, changed max_active and
> restored it, and read from the mapped device before and after the switch.
> Rendered verity.rst with rst2html --halt=warning.
>
> OpenAI Codex helped check the review comments against the source,
> revise the documentation and commit message, and run the tests.
>
>  .../admin-guide/device-mapper/verity.rst      | 29 +++++++++++++++++--
>  1 file changed, 26 insertions(+), 3 deletions(-)
>
> diff --git a/Documentation/admin-guide/device-mapper/verity.rst b/Documentation/admin-guide/device-mapper/verity.rst
> index 9e9d4b8157c0..8669d8671795 100644
> --- a/Documentation/admin-guide/device-mapper/verity.rst
> +++ b/Documentation/admin-guide/device-mapper/verity.rst
> @@ -169,9 +169,12 @@ root_hash_sig_key_desc <key_description>
>      can no longer be turned off.
>
>  try_verify_in_tasklet
> -    If verity hashes are in cache and the IO size does not exceed the limit,
> -    verify data blocks in bottom half instead of workqueue. This option can
> -    reduce IO latency. The size limits can be configured via
> +    For I/O within the size limit, dm-verity may verify data blocks
> +    inline at I/O completion or in softirq context. This can reduce latency
> +    when the required hash blocks are cached. On a cache miss, verification
> +    falls back to the target's workqueue.
> +

Thanks for the documentation fix. Slight correction here: verification
also falls back to verify_wq when it cannot complete without sleeping
(e.g., error handling/FEC), not only on a hash cache miss.

> +    The size limits can be configured via
>      /sys/module/dm_verity/parameters/use_bh_bytes. The four parameters
>      correspond to limits for IOPRIO_CLASS_NONE, IOPRIO_CLASS_RT,
>      IOPRIO_CLASS_BE and IOPRIO_CLASS_IDLE in turn.
> @@ -321,6 +324,26 @@ is available at the cryptsetup project's wiki page
>
>    https://gitlab.com/cryptsetup/cryptsetup/wikis/DMVerity
>
> +Workqueue tuning
> +================
> +
> +For each dm-verity target, ``max_active`` limits how many work items can
> +be active per CPU on its workqueue. Data block verification and hash
> +tree prefetch queued there share this limit. Verification that completes
> +inline or in softirq context with ``try_verify_in_tasklet`` is outside
> +this limit.
> +
> +With sysfs enabled, use the mapped device's major and minor numbers to
> +find its workqueues. For example, to check the limits for ``dm-0``::
> +
> +  # dev=$(cat /sys/block/dm-0/dev)
> +  # grep -H . /sys/bus/workqueue/devices/kverityd-"$dev"-*/max_active
> +
> +The numeric suffix can change when the target is recreated. During a
> +table reload, both old and new workqueues may appear. Check the paths
> +again after switching tables. To adjust the limit, write a positive
> +integer to the selected ``max_active`` file.
> +

I agree with Eric: the workqueue tuning specifics should already be
covered in the workqueue documentation and internal workqueue
naming/lookup details should not be in the verity documentation
either. Adding it here just adds more scope for drift if/when
dm-verity's workqueue usage or WQ_SYSFS tunables change. The same is
true for dm-verity using dm-bufio and dm-crypt also using WQ_SYSFS.
Please drop this section and keep just the try_verify_in_tasklet
update.

- Sarthak
