Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370174;
	b=mzavuK+PAepRQ15tz5tk0TTzew6ZAjkmh+LYkx/uQ2LwUellcdAFTsc81FqMpX3psl2h
	 P8othXwKnLhoN7bxZYAP/QQmMx3o88tNBH5LCW/sJczfTTZJGAE53pqoI++D6+TkMW/Kb
	 jmTbg5maI7VNSR6L2wUtnOtz66mJPPrTVdHSttTlUpISuI/j5CYzXCfbqQAAosVh3Tsue
	 JHi3iNhM0s3+FkxtlZSm1UbRAl3/UdZtBOcEpA156HmnsykLw7TG5fjV8Zxj1DXqwgmR3
	 lpFMopNJHKX/ZeI7EMHW994JMcX2RHIOiEuMftulHImLHCekhe6IlxHEH95Dc1PKNng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370174;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=fi7cBU7q/EuTrcaXKqXCe2V1mK/Q4KTl/maR5z2X7Fo=;
	b=JHxLi6s+9I7y59ovSdPznVUEb4b1WQPds9AIMzig9wl1PujE83Z2+vxSj53okYggXqJ9
	 bEhgrrXB4knN9XNM3OyZmI1JOdl2Wj/demjI+AFMto6iHWp/4MOrQf33XjiyJUSRcaObd
	 lIngnY8jTb8fQEXIOgft+kOV5dz6qiLQQ1jigbsneCCVAFeLu4AaSV4o02ewZ7K9N9Yj8
	 Yd78AdPc0njG/CqqP5xD70VeJPdGR0NN8jo5bxu/p76uTyEnzLYmNLRvkg4D+aQHt+8vS
	 LtRgmuyi03+nTDpEfA5DLGOfa99rr1k/ji/4ubG3J4cRDKrt4MnCqZF8HEvudOX5JmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5Ds2Gya;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A57AF606A32D;
	Fri,  4 Dec 2026 07:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5Ds2Gya
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9F7A1F00A0E;
	Fri,  4 Dec 2026 07:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796370174;
	bh=fi7cBU7q/EuTrcaXKqXCe2V1mK/Q4KTl/maR5z2X7Fo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=j5Ds2GyaEOkq0orQtH3YXXImSmzkHlSqfe/eDdC7fNo+ZNHSX5w1K7VoOeDp0QYkZ
	 +QNNYNlQVI9gnBkONQuFddCDGr2ucj8dyjmrIOqZLs9R/4NGhCWbK5L5B7a5Fou9de
	 MmnMxocRptmoOFBPWHrJ+KNhUdkmwN7j5Viwaj9wDtXMXnzxnBIYNuyIsGc4Q9YOx0
	 q3iYuLJRBOlkS9Wnl2GWCUalObTPtyN+R7KZaMSdYwA4ip4ZN7cJXOhDWVmP+sSAuj
	 q/D4prI7Gy036PlShbxgzxC/j0qbS9Csm1vNuTzKV06wR1/VcrYXXqw3UQb2s55f/D
	 chnbu7KyiwvOw==
Message-ID: <68eb8bee-1ab7-483d-a589-8dbd65ef3e64@kernel.org>
Date: Fri, 4 Dec 2026 16:42:51 +0900
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] dm zoned: handle labels that are not
 NUL-terminated
To: Yingjie Wang <x-professor@outlook.com>, Alasdair Kergon <agk@redhat.com>,
 Mike Snitzer <snitzer@kernel.org>, Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 Hannes Reinecke <hare@suse.de>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
References: <20261203090240.1180833-1-x-professor@outlook.com>
 <20261203090306.1181043-1-x-professor@outlook.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261203090306.1181043-1-x-professor@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 18:03, Yingjie Wang wrote:
> If the label in the superblock uses all 32 bytes, it is not
> NUL-terminated.  It is copied to zmd->label, which has the same size and
> is used as a string.  With CONFIG_FORTIFY_SOURCE, the next call of
> dmz_check_sb() crashes:
> 
>   strlen: detected buffer overflow: 33 byte read of buffer size 32
>   kernel BUG at lib/string_helpers.c:1044!
> 
> If the label does not match, it is also printed directly from the
> superblock, which can read past the end of the block:
> 
>   BUG: KASAN: use-after-free in string
>   Read of size 1
> 
> dmzadm 2.0.0 to 2.1.3 create such a label by default if the name of
> the device has at least 28 characters.
> 
> Add space for the terminating NUL byte to zmd->label, so that labels
> of up to 32 characters are supported, and limit the length of the
> label that is printed from the superblock.
> 
> Fixes: bd5c40313a14 ("dm zoned: metadata version 2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yingjie Wang <x-professor@outlook.com>
> ---
> v2: Fix the commit message, the code is unchanged.  Volumes with such a
> label from dmzadm 2.0.0 and 2.1.3 (28-character device name, single and
> two devices) now load and work; without the patch, they hit the strlen()
> BUG above with CONFIG_FORTIFY_SOURCE.
> 
>  drivers/md/dm-zoned-metadata.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/md/dm-zoned-metadata.c b/drivers/md/dm-zoned-metadata.c
> index 64e0edaa0044..04ae8e2b3627 100644
> --- a/drivers/md/dm-zoned-metadata.c
> +++ b/drivers/md/dm-zoned-metadata.c
> @@ -145,7 +145,7 @@ struct dmz_metadata {
>  	unsigned int		nr_devs;
>  
>  	char			devname[BDEVNAME_SIZE];
> -	char			label[BDEVNAME_SIZE];
> +	char			label[BDEVNAME_SIZE + 1];
>  	uuid_t			uuid;
>  
>  	sector_t		zone_bitmap_size;
> @@ -1026,7 +1026,7 @@ static int dmz_check_sb(struct dmz_metadata *zmd, struct dmz_sb *dsb,
>  		}
>  		if (strlen(zmd->label) &&
>  		    memcmp(zmd->label, sb->dmz_label, BDEVNAME_SIZE)) {
> -			dmz_dev_err(dev, "mismatching DM-Zoned label, is %s expected %s",
> +			dmz_dev_err(dev, "mismatching DM-Zoned label, is %.32s expected %s",

The copy of the label is at most BDEVNAME_SIZE, so the +1 char is always NUL and
this change is not needed.

>  				    sb->dmz_label, zmd->label);
>  			return -ENXIO;
>  		}


-- 
Damien Le Moal
Western Digital Research
