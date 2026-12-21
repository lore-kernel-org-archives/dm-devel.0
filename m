Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880863;
	b=O7vbcFdMzNaNARdj5SVUHhvEGPN0MJGqKmY0DJwkA7g9YrDkBMtza7IT342dCMTNgoPm
	 tf8+KZrZpFmOr4qaRqGtgwoUUBpaWf1pT7uoRwaO+vbNZ4ocqi6PVb5evHd8WznuyPdHU
	 6W7VW7OtQnmULyPa++8ZRczO5CdKQJKSBrerBay1VCkI95eyBjh/7lMRHwZu/hTfRu0Wm
	 X0EAWfMMJAsNNN9j79UPgLs3ZdwurQ4P4jwaSKKarbD2DCr15gCdcw4anic9IMD3+MGdp
	 ex7kUMOxDDhm1Gf8zThcUzMkOBNxHJjzopCOca72u2tjGkZQP02nX2ZOdRnl225Ij4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880863;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=taVlQ4CqSDOMz3heoZf8KxqD1bnJPIufDE6yC7z8/z4=;
	b=3UwW1s/Pv/DanI+s08wZHyVr/0OOQjKE9YfumRCDjmxUN2mwKzknVMywnBI3w0iDEl2r
	 Zy39WxDXTwFHxR2xiHTSr95Z88sgoOKEV6gXqnVhMxZK+IqF1gHMSOdzKtsPXUTj8KLdX
	 QNBM34eM9/2YlNXrm9IawjVkvv6lQqQQ6xDuCVgtbvmICX37LRUzy1CVdzCfTdfmfV3ZG
	 0j2COhvwKos9rZDvbhQS0irTV7AOF0kjHOOLlvQG8HN5K/Y9xKxP2cOnzykTosy9MFwfA
	 5G6OQ+9M+NhHnThJ+FsOepgZqa3dgViOt9lJD3LDg7EkRhhYx8zPMTzx3jwn78eWeOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iY0mCG39;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F0F606A330;
	Mon, 21 Dec 2026 19:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iY0mCG39
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 159721F000D9;
	Mon, 21 Dec 2026 19:21:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797880863;
	bh=taVlQ4CqSDOMz3heoZf8KxqD1bnJPIufDE6yC7z8/z4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iY0mCG39rgFG3pALngBkqVrGeiaLEf/GHRs9x3//IPP8xfZvZbIdIIwYZnlAc/Wa9
	 RlNKHYYToBCBkEpUmLCulcAeiNHXUqLwuWu/5q0E5j9Z/hKKV7w5aj/XMU8bRaWWs3
	 bgkvQrgKKCgrj6UclBqNUnJmWJWgAGewjTfO32rX7wQLYbfYX41ed4O8GqBQFgCBt3
	 VOeZm3NSs636bx2bu7brKum/FVodSxvUn9s0hHNpk9TVfLwTmZhUJkrVf51r/sEfgw
	 hKT7BP4k5WabwNuFItaL/cMD4Tmh/5rz0dvYH0K5pA1tGdfjyrkyyecKFjk3IBerrY
	 7Jl9tTh9HqFzg==
Date: Mon, 21 Dec 2026 19:21:01 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: shao.mingyin@zte.com.cn
Cc: dm-devel@lists.linux.dev, agk@redhat.com, snitzer@kernel.org,
	mpatocka@redhat.com, bmarzins@redhat.com, sarthakkukreti@google.com,
	bgeffon@google.com, stevensd@chromium.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v3] dm-verity: clarify try_verify_in_tasklet description
Message-ID: <20261221192101.GB16085@google.com>
References: <202612212207010903d2ABOnVkftzTuVXaOtFR@zte.com.cn>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <202612212207010903d2ABOnVkftzTuVXaOtFR@zte.com.cn>

On Mon, Dec 21, 2026 at 10:07:01PM +0800, shao.mingyin@zte.com.cn wrote:
> From: Shao Mingyin <shao.mingyin@zte.com.cn>
> 
> The description of try_verify_in_tasklet implies that small reads with
> cached hashes are always verified in a bottom half. Verification can
> also run inline at I/O completion or go directly to the target's
> workqueue if the CPU needs to reschedule.
> 
> Describe both ways dm-verity can verify data blocks without sleeping.
> Explain why a cache miss or a hash mismatch can force a retry on the
> target's workqueue.
> 
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
> ---
> Changes in v3:
> - Drop the Workqueue tuning section.
> - Explain why verification falls back to the target's workqueue on
>   a hash cache miss or when error handling (including FEC) may sleep.
> 
> v2: https://lore.kernel.org/all/20261221014744533dQdG6gfVp9dHi8fqFQM-y@zte.com.cn/
> v1: https://lore.kernel.org/all/2026121618275562926dldI9YZxdvJ5Ovov1it@zte.com.cn/
> 
> Documentation only. Checked the described fallback paths in
> drivers/md/dm-verity-target.c on next-20261204 and rendered verity.rst
> with rst2html --halt=warning.
> 
> OpenAI Codex helped check the review comments against the source,
> revise the documentation and commit message, and run the checks.
> 
>  Documentation/admin-guide/device-mapper/verity.rst | 12 +++++++++---
>  1 file changed, 9 insertions(+), 3 deletions(-)
> 
> diff --git a/Documentation/admin-guide/device-mapper/verity.rst b/Documentation/admin-guide/device-mapper/verity.rst
> index 9e9d4b8157c0..70e6efa9209b 100644
> --- a/Documentation/admin-guide/device-mapper/verity.rst
> +++ b/Documentation/admin-guide/device-mapper/verity.rst
> @@ -169,9 +169,15 @@ root_hash_sig_key_desc <key_description>
>      can no longer be turned off.
>  
>  try_verify_in_tasklet
> -    If verity hashes are in cache and the IO size does not exceed the limit,
> -    verify data blocks in bottom half instead of workqueue. This option can
> -    reduce IO latency. The size limits can be configured via
> +    For I/O within the size limit for its priority class, dm-verity may
> +    verify data blocks inline at I/O completion or in softirq context.
> +    This can reduce latency when the required hash blocks are cached.
> +
> +    If verification cannot complete without sleeping, dm-verity retries
> +    it on the target's workqueue. For example, it may need to read an
> +    uncached hash block or handle a hash mismatch, possibly using FEC.
> +

Maybe "on a kworker" instead of "on the target's workqueue".  The latter
conflates the concept of workqueues (which includes the BH workqueue)
with the kworker execution context, and it commits to a one-to-one
mapping between targets and workqueues (which could change in the
future).

The new wording also isn't clear whether the described behavior is with
the option or without the option.  The first sentence should either
continue to use the imperative tense ("For I/O within the size limit for
its priority class, try to verify ..."), or it should have the option as
the subject of the sentence ("For I/O within the size limit for its
priority class, this option causes dm-verity to try to verify ...").

Note that inline verification is also intentionally conditional
!need_resched(), i.e. it isn't done if the scheduler wants to switch
away from current.  The proposal still misleadingly implies that "If
verification cannot complete without sleeping" is the only condition.

There are likely to be some other conditions in the future too, as we
work to find the optimal conditions for it.
https://lore.kernel.org/linux-block/20261214022608.72385-5-ebiggers@kernel.org/
for example adds inline verification for blk-crypto-fallback decryption
with slightly different conditions.  The conditions it uses are likely a
bit better than what dm-verity uses and should be adopted there too.

So please try to avoid over-documenting implementation details, as they
can and will change in the future.

- Eric
