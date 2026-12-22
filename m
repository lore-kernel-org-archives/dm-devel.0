Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963842;
	b=zb6E3QbyZkz8DfZejrColahhCjInK2Qc4JyxgVu5KjuahZzQPo6DhxmauuhdFSNJZOvp
	 qRG1/4JOseqEYFWxX97P5x91/qsJuAkxRHMOIPVuEnTfyL6PPUUx1CYmULC0nwAmYQOPU
	 Xk+nxyfCAhdP4YYO+QLffbmaljG1PUjnrZ5oWMNQnPpQ5opGIRc8aZm3iNmQ8u4eUTC/w
	 VB2IV+nYufwJqcWhUp5cSa9snkt0My9j+eqLya7H1suhhsrNepYJGza82IJlA0Vs/Fmu2
	 Neu6j5+eb3Eo2JNLKYEwEBKK4uLHfbU7qOznwzuwe+mChSgp4PWACwcIl+hATlmAwaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963842;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sWh28rUYBxVaxOhvV1LTjEagbjKrhihIh6KQAvdKEJw=;
	b=e/5vjRqLYinc1tmgrP5ceaJ4KrFuDT/8VRKE8TQ6vCRx3p6yPmIWwNm3RnOSuI/oXBR3
	 LKRJItspKs05X+0UBpkv8ouG6eJ+8vjbv7kdobveYXarMjNOEVJep9/yFlOf3CSpUh05u
	 0yj+/6uW6WpezRzN57Us8ovt39kEacw3RZyajXmkbzHTlO0RhNrPYmAGZfogWPJ9Mus1z
	 5fALVjx1GfOaH8rUmHbFGEwVeWtQRnfLnzzWGqKUcCQvxSfwh9ZeySikeKimkSp6BknOA
	 wiGjcH+MFOg2ma+PwSnTVe2Dv6as5Nm95+Hh/eS9CdAeMSn+lcwXm3R/Ppn9b32BSfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3p2smmz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74ECD606A31A;
	Tue, 22 Dec 2026 18:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3p2smmz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBEF51F000D9;
	Tue, 22 Dec 2026 18:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797963842;
	bh=sWh28rUYBxVaxOhvV1LTjEagbjKrhihIh6KQAvdKEJw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E3p2smmzJzx2Sge3yZJZKCQT1Yf1ZzeV0is7wZTafF/kB0zZsOeAQOyFey4AcoKLs
	 DeX9D5hphhtpQTp/ZfLNM2A4wL4JgIwyu30LWQW+i7DJIjbZTS1zDz8dR9mu7U4Gnn
	 ap6jv1ztE+Nj+qzYqB87F6ZgYQj2d8Ey6GPvyDiEvavv5OZZEiUZVtpmtPk8+vBo1i
	 aQ29Livbi6KOTb8rbgN+gFmSYTa4YvxOvkwI3ulsPuU2q3JoSIBbnITLk9O+D9lxua
	 FiNkB99OUWGzfxTUSfZzVzXxVgywAACGIxzMF2DQUsEwOdzU9BmSzcX2SnGkReBz7f
	 g6mjY7Xr8yhHg==
Date: Tue, 22 Dec 2026 18:24:00 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: shao.mingyin@zte.com.cn
Cc: dm-devel@lists.linux.dev, agk@redhat.com, snitzer@kernel.org,
	mpatocka@redhat.com, bmarzins@redhat.com, sarthakkukreti@google.com,
	bgeffon@google.com, stevensd@chromium.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v4] dm-verity: clarify try_verify_in_tasklet description
Message-ID: <20261222182400.GD817903@google.com>
References: <20261222203920195MJ2ppJRoruz7alq5KEmpj@zte.com.cn>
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
In-Reply-To: <20261222203920195MJ2ppJRoruz7alq5KEmpj@zte.com.cn>

On Tue, Dec 22, 2026 at 08:39:20PM +0800, shao.mingyin@zte.com.cn wrote:
> From: Shao Mingyin <shao.mingyin@zte.com.cn>
> 
> The description of try_verify_in_tasklet implies that small reads with
> cached hashes are always verified in a bottom half. It also does not
> make clear how the option relates to the path taken when verification
> is deferred.
> 
> Update the description so the option is the subject of the sentence and
> dm-verity only tries to verify data blocks inline at I/O completion or
> in softirq context. Otherwise, the data blocks are verified on a
> kworker, for example when an uncached hash block or a hash mismatch
> requires sleeping. Avoid implying that needing to sleep is the only
> condition for deferring verification or over-documenting implementation
> details that may change.
> 
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
> ---
> Changes in v4:
> - Refer to the kworker execution context instead of the target's
>   workqueue.
> - Make the option the subject of the first sentence and say that
>   dm-verity tries inline or softirq verification.
> - Replace the sleep-only fallback condition with a general fallback
>   statement and keep the examples without documenting implementation
>   details.
> 
> v3: https://lore.kernel.org/all/202612212207010903d2ABOnVkftzTuVXaOtFR@zte.com.cn/
> v2: https://lore.kernel.org/all/20261221014744533dQdG6gfVp9dHi8fqFQM-y@zte.com.cn/
> v1: https://lore.kernel.org/all/2026121618275562926dldI9YZxdvJ5Ovov1it@zte.com.cn/
> 
> Documentation only. Checked the described paths in
> drivers/md/dm-verity-target.c on next-20261221 and rendered verity.rst
> with rst2html --halt=warning.
> 
> OpenAI Codex helped check the review comments against the source,
> revise the documentation and commit message, and run the checks.
> 
>  Documentation/admin-guide/device-mapper/verity.rst | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/Documentation/admin-guide/device-mapper/verity.rst b/Documentation/admin-guide/device-mapper/verity.rst
> index 9e9d4b8157c0..37a193d7b8c0 100644
> --- a/Documentation/admin-guide/device-mapper/verity.rst
> +++ b/Documentation/admin-guide/device-mapper/verity.rst
> @@ -169,9 +169,16 @@ root_hash_sig_key_desc <key_description>
>      can no longer be turned off.
>  
>  try_verify_in_tasklet
> -    If verity hashes are in cache and the IO size does not exceed the limit,
> -    verify data blocks in bottom half instead of workqueue. This option can
> -    reduce IO latency. The size limits can be configured via
> +    For I/O within the size limit for its priority class, this option
> +    causes dm-verity to try to verify data blocks inline at I/O completion
> +    or in softirq context. This can reduce latency when the required
> +    hash blocks are cached.
> +
> +    Otherwise, dm-verity verifies the data blocks on a kworker. For
> +    example, it may need to read an uncached hash block or handle a
> +    hash mismatch, possibly using FEC.
> +
> +    The size limits can be configured via
>      /sys/module/dm_verity/parameters/use_bh_bytes. The four parameters
>      correspond to limits for IOPRIO_CLASS_NONE, IOPRIO_CLASS_RT,
>      IOPRIO_CLASS_BE and IOPRIO_CLASS_IDLE in turn.
> 
> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54

Reviewed-by: Eric Biggers <ebiggers@kernel.org>

- Eric
