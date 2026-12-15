Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323639;
	b=Qbv19uDlBQ9NpbGPZnfv8e90dV1cyRYU6NxbxN2m6j+H07/5W9qFwm7Soid2JUycCsAN
	 GmBS/0ZPPJEv3cHvMI5jqYyzGAs1mt0FGaOeMCAMsmduEQYXWf7DYckaNTmWF1uIUmZvg
	 8ttkkktbmZiFpCVAoFzN1Ue+yseozRYIeYYczvDJoGAC26OZl53Da6bWDHf1sEzRnL3k6
	 BqO6CAS5lrrCqHYSfLK8T2WFokxtf6ncImDDaSLJ1HMJKYdKBqDcg3fjYpr6FUtvgtIvC
	 XUA8C8s3yJpszD8kJyv2x7LB4yene9r9lE57WJ+x3A6rp/6l5nNzVLnrHNxPWprVOEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323639;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=89xP9NUN1zZE5Egt6iWehifl4/GTq6l72V+xuWijpg8=;
	b=TEU8g3BTE2c/le55F2RhKk3RVZ2WffYaZdvvEf2rcBRvmsWc56GuZCoFhYgl8Or6OU8d
	 Xe1ygV4hvqjrgIYw/MbPvkfyV0IH2DmD+p0lzKLvjljU901SpMw6l5WU5j/Hf3CsXD4j8
	 BtsQH+Py1m5S/nKoamC4vX7mZ6p73nXMBgW2NysMvZ/vaBaO3rC8vczfLe1Mmrio6DoKu
	 xy2GfxtVflYU6QtYfAgXMihLRJ2FCOcIiJbB6zzkjSh1JCQOrag69qNfaxEsOLRSnP1QZ
	 B11j7fQflILCVUuTuG71jFoyKi820eai7VfsCZaLCANyctVAKC0nn3jjWLrHlZQsEzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pliZWKvT;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9A6606A31D;
	Tue, 15 Dec 2026 08:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B9A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pliZWKvT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=89xP9NUN1zZE5Egt6iWehifl4/GTq6l72V+xuWijpg8=; b=pliZWKvTsM8dqbPpphMKm2q97V
	5QZm9aYZHy3Ny+xIChMiVaTTwnwig6muNsxEXPIXeL6CPxy5wRZcY50jtmFiH8ITWGz2ymbRfKDNE
	Tx4q3hSFqCxSH1E/eBgXfcsJaO3CaguI8QTjF85mcBma9xx035TUHyVAF9faakiBSeR2QqRQQET4r
	xddU/lwjEOruVdjKqVU5OwQVGbfdIxdmABnZaEK5+mS406aUhGopfLp6gmoK7rvabt6b4tFIQPrwb
	gPgwIXlvHCm3KO+kq25FilH3nQMlzKqZ3ZG//gZ3L1SwVhyklv4FEi6DnITHD2tlMULMHRWXDLXgX
	GjjC1cMw==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNyv-00000009usT-0fuQ;
	Tue, 15 Dec 2026 08:33:57 +0000
Date: Tue, 15 Dec 2026 00:33:57 -0800
From: Christoph Hellwig <hch@infradead.org>
To: tongzhiwei <tongzhiwei@cmss.chinamobile.com>
Cc: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Christoph Hellwig <hch@infradead.org>, dm-devel@lists.linux.dev,
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] block: warn about and reject a sub-sector discard
 granularity
Message-ID: <ayD7dZRrZd_V6S4x@infradead.org>
References: <20261215025224.1021-1-tongzhiwei@cmss.chinamobile.com>
 <20261215074738.1133-2-tongzhiwei@cmss.chinamobile.com>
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
In-Reply-To: <20261215074738.1133-2-tongzhiwei@cmss.chinamobile.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Tue, Dec 15, 2026 at 03:47:36PM +0800, tongzhiwei wrote:
> A discard granularity smaller than a sector makes no sense: the
> discard alignment calculation divides by the granularity in
> 512-byte sectors, so such a value shifts down to zero.
> blk_validate_limits() silently replaces the value, which hides
> the producer bug, so warn about it before the value is replaced.
> 
> blk_stack_limits() has no equivalent check, but it also receives
> unvalidated input: dm_calculate_queue_limits() applies the
> target's io_hints() callback to a temporary queue_limits and
> stacks it directly, and that is how the since-fixed sector-unit
> chunk size of snapshot_io_hints() (commit d7216d7be2bb) crashed
> with a divide by zero in queue_limit_discard_alignment().
> Because stacking takes the maximum of the two granularities,
> the bad value has to be caught at the entry of blk_stack_limits(),
> before it disappears into the combined limits.
> 
> When blk_stack_limits() returns -EINVAL, dm_calculate_queue_limits()
> must fail the table load instead of printing a warning and
> loading a table whose limits do not reflect the target.  It
> already returns -EINVAL for invalid device areas, and its
> callers, dm_setup_md_queue() and dm_swap_table(), propagate
> errors unchanged, so this reaches the DM_TABLE_LOAD ioctl or
> the table swap.
> 
> Link: https://lore.kernel.org/r/20261120103040.610-1-tongzhiwei@cmss.chinamobile.com
> Tested-by: tongzhiwei <tongzhiwei@cmss.chinamobile.com>
> 
> Signed-off-by: tongzhiwei <tongzhiwei@cmss.chinamobile.com>
> ---
> Changes since v1:
> - move the notes below the --- separator and shorten the
>   commit message, per review
> - use pr_warn_once() instead of WARN_ON_ONCE() in
>   blk_validate_limits(), because unprivileged input such as
>   an UBLK_F_UNPRIVILEGED_DEV ublk daemon can carry the value
>   and must not be able to trip panic_on_warn
> - return -EINVAL from blk_stack_limits() without WARN, to avoid
>   triggering panic_on_warn
> - add runtime testing
> 
> NOTE: this commit is reviewed and worked by LLM and human.
> 
> Thanks to Christoph Hellwig for the review and the encouragement
> to work on this issue.
> 
>  block/blk-settings.c  | 13 ++++++++++++-
>  drivers/md/dm-table.c |  9 ++++++++-
>  2 files changed, 20 insertions(+), 2 deletions(-)
> 
> diff --git a/block/blk-settings.c b/block/blk-settings.c
> --- a/block/blk-settings.c
> +++ b/block/blk-settings.c
> @@ -439,6 +439,11 @@
>  
>  	lim->max_discard_sectors =
>  		min(lim->max_hw_discard_sectors, lim->max_user_discard_sectors);
> +	if (lim->discard_granularity &&
> +	    lim->discard_granularity < SECTOR_SIZE)
> +		pr_warn_once("discard_granularity %u is smaller than a sector\n",
> +			      lim->discard_granularity);
> +

This should return -EINVAL as well.

> --- a/drivers/md/dm-table.c
> +++ b/drivers/md/dm-table.c
> @@ -1781,6 +1781,7 @@
>  	struct queue_limits ti_limits;
>  	unsigned int zone_sectors = 0;
>  	bool zoned = false;
> +	int r;
>  
>  	dm_set_stacking_limits(limits);
>  
> @@ -1836,7 +1837,13 @@
>  		 * Merge this target's queue limits into the overall limits
>  		 * for the table.
>  		 */
> -		if (blk_stack_limits(limits, &ti_limits, 0) < 0)
> +		r = blk_stack_limits(limits, &ti_limits, 0);
> +		if (r == -EINVAL) {
> +			DMWARN("%s: target '%s' returned invalid queue limits",
> +			       dm_device_name(t->md), ti->type->name);
> +			return -EINVAL;
> +		}
> +		if (r < 0)
>  			DMWARN("%s: adding target device (start sect %llu len %llu) "

And this is only barely related change to improve the error reporting
in dm.  Please send this to the dm maintiners as a separate independent
patch.

