Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579735;
	b=e3Pug92XNrd6n+2f1JTJFoiHcGR6jrMxGVrx5GWEMO1mW5ATNDZQyVFXIX2aILZnBJox
	 dWo0WH7bK8Ap0R+iYqiPubRghEz/OBR0HDtFGYX0VXjcgJqsB8wvM1CiQDYoILpFf7Zj9
	 TnBLAFpD5s5o+KemE08i8OQF1/Ue95Lu+12yj9LRWRYk3M43+YQ75D98us/djZ+OJZ/We
	 0VOcBgKtMD5CL7d711XH43Dh3E/RnSKD1Q39prd9RF/PyNxcKW+pgjaJSUmj4Cb40pirg
	 QBTVZmSIT1QWXEbWwampNSDRYEpHLb/6fbWDxpBV9Rd9ychS8gy9KjvJ+3fgdlS7dZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579735;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=HpJ9IVok82k9rZU/8ne4Prhl+XcczgZsaeqlA4iFnpU=;
	b=yuKh4c4OobVQP3vM+dLo+PRFGRuOMd8g1WZd2P3IPaxmCT55b6eBt8kEGBog6JiqPVXk
	 0Cxfm65ximFVGVaGJbTwHzp4TX3MiCEJWXRfUIDgkjRb9b7ZCHRQ1cPAU5aV6Xe7Dgyqy
	 ytoEGtw6J5fOFZ7Vv6r5PfuugMRXZB9EsrK0AnkDM2Kvnq1hJmpbNJsgRjg8oN1MVrBtd
	 uB6Mw+Io1UwibgJ8b+/cKIyf6P+3nzua/SMdwU2i2TenL+cGDhc0cd84yrVcpuVIuLrM2
	 DPJ/UQpXOpHOj1J0A1U1yXzDC2SxNYCbIjoTivgTGVwdhwvfn+0OL5uhy6oGRovV0Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BSxeFxYQ;
	arc=none smtp.remote-ip=95.215.58.128
Received: from mta1.migadu.com (out-128.mta1.migadu.com [95.215.58.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75FE1606A322
	for <dm-devel@lists.linux.dev>; Sun,  6 Dec 2026 17:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75FE1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BSxeFxYQ
X-Envelope-To: dm-devel@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=/UFb3rYTBapzENQVzTvGHGZmVli6A567wzAm+Qddtq4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796579732; v=1; x=1797184532;
 b=BSxeFxYQXA1jO+dYuG5wuMp1SmvSC41emFW6bblnLWVFtYMApFH1oIp5pDNlDBepV7H1EmZ6
 9xM0ka+gWsRjaeORPIgV9r1ffSvBuAWZsG5WtYoNWVkq24YesLTIsZN+oYh3my6kroZFkUKQ/Gv
 IEDqw9WqjcyLwq8wwlypm2J8=
X-Envelope-To: dm-devel@lists.linux.dev
Received: by mta10.migadu.com with ESMTPS id 9910c13c09587edc;
	Sun, 06 Dec 2026 17:55:31 +0000
X-Mizu-Trace-ID: 9910c13c09587edc
X-Migadu-Flow: FLOW_OUT
Message-ID: <02284af4-54a1-4345-83f0-0851bf3d429f@linux.dev>
Date: Sun, 6 Dec 2026 17:55:28 +0000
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
Subject: Re: [PATCH v9 07/29] libmultipath: Add delayed removal support
To: sashiko-reviews@lists.linux.dev, james.bottomley@hansenpartnership.com,
 mkp@kernel.org
Cc: hare@suse.com, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, snitzer@kernel.org, jmeneghi@redhat.com,
 bmarzins@redhat.com, dm-devel@lists.linux.dev, hch@lst.de,
 michael.christie@oracle.com
References: <20261108204733.557995-1-john.garry@linux.dev>
 <20261108204733.557995-8-john.garry@linux.dev>
 <sashiko-outbox-204065@kernel.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <sashiko-outbox-204065@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/8/26 21:11, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [High] libmultipath: race between mpath_add_device() and
>    mpath_can_remove_head()
> - [High] libmultipath: UAF from unsynchronized remove_work on head
>    teardown
> - [Medium] libmultipath: drv_module ref leak in mpath_can_remove_head()
> - [Medium] libmultipath: missing requeue kick in
>    mpath_delayed_removal_secs_store()
> - [Medium] libmultipath: remove_work initialized in
>    mpath_alloc_head_disk() instead of mpath_head_init()
> - [Low] libmultipath: unchecked HZ overflow in
>    mpath_delayed_removal_secs_store()

I think that I have been through all of these before and made the driver 
robust against them. I'll check them again, but it takes a bit of time 
to analyze thoroughly these extreme corner cases.

EOM

> --
> 
> commit ac55fad5ec89b5f2112b89a2a217ff2d12ec50d8
> Author: John Garry <john.garry@linux.dev>
> 
> libmultipath: Add delayed removal support
> 
> This commit adds delayed head removal support to libmultipath, keeping the
> multipath disk present and requeuing I/O for a configurable duration when all
> paths are lost.
> 
>> diff --git a/lib/multipath.c b/lib/multipath.c
>> index fd78218244472..cdf8fbc5105b3 100644
>> --- a/lib/multipath.c
>> +++ b/lib/multipath.c
>> @@ -67,6 +67,9 @@ int mpath_add_device(struct mpath_device *mpath_device, struct gendisk *disk,
>>   	list_add_tail_rcu(&mpath_device->siblings, &mpath_head->dev_list);
>>   	mutex_unlock(&mpath_head->lock);
>>   
>> +	if (cancel_delayed_work(&mpath_head->remove_work))
>> +		module_put(mpath_head->drv_module);
>> +
>>   	return 0;
>>   }
>>   EXPORT_SYMBOL_GPL(mpath_add_device);
> 
> [ ... ]
> 
>> @@ -482,6 +494,39 @@ static void mpath_requeue_work(struct work_struct *work)
>>   	}
>>   }
>>   
>> +bool mpath_can_remove_head(struct mpath_head *mpath_head)
>> +{
>> +	unsigned long delay;
>> +	bool remove = false;
>> +
>> +	mutex_lock(&mpath_head->lock);
>> +	/*
>> +	 * Ensure that no one could remove this module while the head
>> +	 * remove work is pending.
>> +	 */
>> +	if (mpath_head_queue_if_no_path(mpath_head) &&
>> +	    !check_mul_overflow(mpath_head->delayed_removal_secs, HZ, &delay) &&
>> +	    try_module_get(mpath_head->drv_module)) {
>> +		mod_delayed_work(mpath_wq, &mpath_head->remove_work, delay);
> 
> [Severity: Medium]
> Does this leak a reference on mpath_head->drv_module if
> mpath_head->remove_work is already pending?
> 
> try_module_get() increments the module refcount before mod_delayed_work() is
> called.  When remove_work is already pending, mod_delayed_work() updates the
> existing timer in place and returns true, but neither mpath_remove_head_work()
> nor cancel_delayed_work() in mpath_add_device() will run more than once to
> drop the extra reference, preventing the driver module from unloading.
> 
>> +	} else {
>> +		remove = true;
>> +	}
>> +
>> +	mutex_unlock(&mpath_head->lock);
>> +	return remove;
>> +}
>> +EXPORT_SYMBOL_GPL(mpath_can_remove_head);
> 
> [Severity: High]
> Can a race between mpath_add_device() and mpath_can_remove_head() remove an
> active mpath_head while paths are present on dev_list, or cancel remove_work
> after dev_list becomes empty?
> 
> mpath_delete_device() drops mpath_head->lock before calling
> mpath_synchronize() and before the caller invokes mpath_can_remove_head(),
> and neither mpath_can_remove_head() nor mpath_remove_head_work() rechecks
> list_empty(&mpath_head->dev_list) under mpath_head->lock:
> 
> CPU0                                  CPU1
> mpath_delete_device()
>    mutex_lock(&mpath_head->lock)
>    list_del_rcu(&dev1->siblings)
>    last_path = true
>    mutex_unlock(&mpath_head->lock)
>                                        mpath_add_device()
>                                          mutex_lock(&mpath_head->lock)
>                                          list_add_tail_rcu(&dev2->siblings,
>                                                            &mpath_head->dev_list)
>                                          mutex_unlock(&mpath_head->lock)
>                                          cancel_delayed_work(&remove_work)
>    mpath_synchronize()
> mpath_can_remove_head()
>    mutex_lock(&mpath_head->lock)
>    remove = true (or queues remove_work)
>    mutex_unlock(&mpath_head->lock)
>    --> removes head with dev2 on dev_list
> 
> Conversely, because mpath_add_device() calls cancel_delayed_work() after
> releasing mpath_head->lock, if dev2 is deleted on another CPU and
> mpath_can_remove_head() queues remove_work before CPU1 runs
> cancel_delayed_work(), CPU1 cancels the newly armed remove_work even though
> dev_list is now empty.
> 
>> +
>> +static void mpath_remove_head_work(struct work_struct *work)
>> +{
>> +	struct mpath_head *mpath_head = container_of(to_delayed_work(work),
>> +			struct mpath_head, remove_work);
>> +	struct module *drv_module = mpath_head->drv_module;
>> +
>> +	mpath_head->mpdt->remove_head(mpath_head);
>> +	module_put(drv_module);
>> +}
> 
> [Severity: High]
> Can mpath_remove_head_work() cause a use-after-free on mpath_head during head
> teardown or path flapping?
> 
> Unlike requeue_work and partition_scan_work, neither mpath_put_disk() nor
> mpath_head_uninit() cancels or flushes mpath_head->remove_work, and
> mpath_add_device() uses non-synchronous cancel_delayed_work():
> 
> CPU0 (mpath_wq)                       CPU1
> mpath_remove_head_work()
>    [work dequeued; PENDING cleared]
>                                        mpath_add_device()
>                                          cancel_delayed_work(&remove_work)
>                                            --> returns false
>                                        mpath_delete_device()
>                                        mpath_can_remove_head()
>                                          --> returns true (or re-arms timer)
>                                        remove_head() frees mpath_head
>    mpath_head->mpdt->remove_head()  <-- use-after-free
> 
> Similarly, if remove_work is armed and a subsequent path probe fails and tears
> down the head before reaching mpath_add_device(), mpath_head can be freed
> while remove_work is still pending in the timer wheel.
> 
>>   void mpath_remove_disk(struct mpath_head *mpath_head)
>>   {
>>   	if (test_and_clear_bit(MPATH_HEAD_DISK_LIVE, &mpath_head->flags)) {
>> @@ -529,6 +574,9 @@ int mpath_alloc_head_disk(struct mpath_head *mpath_head,
>>   	mpath_head->disk->private_data = mpath_head;
>>   	mpath_head->disk->fops = &mpath_ops;
>>   
>> +	INIT_DELAYED_WORK(&mpath_head->remove_work, mpath_remove_head_work);
>> +	mpath_head->delayed_removal_secs = 0;
>> +
>>   	set_bit(GD_SUPPRESS_PART_SCAN, &mpath_head->disk->state);
>>   
>>   	return 0;
> 
> [Severity: Medium]
> Should remove_work and delayed_removal_secs be initialized in
> mpath_head_init() instead of mpath_alloc_head_disk()?
> 
> If mpath_alloc_head_disk() is called again on an existing mpath_head after
> mpath_put_disk(), resetting delayed_removal_secs to 0 here without clearing
> MPATH_HEAD_QUEUE_IF_NO_PATH leaves the flag out of sync with
> delayed_removal_secs.  mpath_available_path() then continues returning true
> when no paths exist, causing mpath_bdev_submit_bio() to requeue I/O
> indefinitely even though delayed_removal_secs is 0.  Initializing remove_work
> in mpath_head_init() alongside requeue_work and partition_scan_work also
> ensures remove_work is initialized before mpath_add_device() can touch it.
> 
> [ ... ]
> 
>> +ssize_t mpath_delayed_removal_secs_store(struct mpath_head *mpath_head,
>> +			const char *buf, size_t count)
>> +{
>> +	unsigned int sec;
>> +	ssize_t ret;
>> +
>> +	ret = kstrtouint(buf, 0, &sec);
>> +	if (ret < 0)
>> +		return ret;
>> +
>> +	mutex_lock(&mpath_head->lock);
>> +	mpath_head->delayed_removal_secs = sec;
>> +	if (sec)
>> +		set_bit(MPATH_HEAD_QUEUE_IF_NO_PATH, &mpath_head->flags);
>> +	else
>> +		clear_bit(MPATH_HEAD_QUEUE_IF_NO_PATH, &mpath_head->flags);
>> +	mutex_unlock(&mpath_head->lock);
> 
> [Severity: Low]
> On 32-bit architectures, can storing a large sec value set
> MPATH_HEAD_QUEUE_IF_NO_PATH while mpath_can_remove_head() immediately removes
> the head?
> 
> mpath_delayed_removal_secs_store() accepts any unsigned int and sets
> MPATH_HEAD_QUEUE_IF_NO_PATH without checking whether sec * HZ overflows
> unsigned long.  When sec > ULONG_MAX / HZ on 32-bit systems, I/O is requeued
> on path loss, but check_mul_overflow() in mpath_can_remove_head() fails and
> falls back to immediate head removal with zero delay.
> 
>> +
>> +	/*
>> +	 * Ensure that update to MPATH_HEAD_QUEUE_IF_NO_PATH is seen
>> +	 * by its reader.
>> +	 */
>> +	mpath_synchronize(mpath_head);
>> +
>> +	return count;
>> +}
> 
> [Severity: Medium]
> When delayed_removal_secs is set to 0, does this leave previously queued BIOs
> stalled on mpath_head->requeue_list?
> 
> Clearing MPATH_HEAD_QUEUE_IF_NO_PATH stops new BIOs from being queued when no
> paths are available, but without calling
> mpath_schedule_requeue_work(mpath_head) after mpath_synchronize(), BIOs that
> were already added to requeue_list while MPATH_HEAD_QUEUE_IF_NO_PATH was set
> are not kicked to fail.
> 

